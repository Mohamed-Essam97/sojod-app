import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../../domain/entities/settings_entity.dart';
import '../../domain/entities/last_read_entity.dart';

const _keySettings = 'settings';
const _keyLastRead = 'last_read';

class SettingsLocalDatasource {
  final SharedPreferences _prefs;

  SettingsLocalDatasource(this._prefs);

  SettingsEntity getSettings() {
    final json = _prefs.getString(_keySettings);
    if (json == null) return const SettingsEntity();
    try {
      final map = jsonDecode(json) as Map<String, dynamic>;
      return SettingsEntity(
        themeMode: ThemeModeEnum.values.firstWhere(
          (e) => e.name == map['themeMode'],
          orElse: () => ThemeModeEnum.system,
        ),
        quranFontSize: (map['quranFontSize'] as num?)?.toDouble() ?? 24.0,
        reciterId: _normalizeReciterId(map['reciterId'] as String? ?? 'Alafasy_128kbps'),
        locale: map['locale'] as String? ?? 'en',
      );
    } catch (_) {
      return const SettingsEntity();
    }
  }

  Future<void> saveSettings(SettingsEntity s) async {
    final map = {
      'themeMode': s.themeMode.name,
      'quranFontSize': s.quranFontSize,
      'reciterId': s.reciterId,
      'locale': s.locale,
    };
    await _prefs.setString(_keySettings, jsonEncode(map));
  }

  LastReadEntity? getLastRead() {
    final json = _prefs.getString(_keyLastRead);
    if (json == null) return null;
    try {
      final map = jsonDecode(json) as Map<String, dynamic>;
      return LastReadEntity(
        type: LastReadType.values.firstWhere(
          (e) => e.name == map['type'],
          orElse: () => LastReadType.surah,
        ),
        surahNumber: map['surahNumber'] as int? ?? 1,
        ayahNumber: map['ayahNumber'] as int? ?? 1,
        juz: map['juz'] as int?,
        page: map['page'] as int?,
        timestamp: DateTime.tryParse(map['timestamp'] as String? ?? '') ?? DateTime.now(),
      );
    } catch (_) {
      return null;
    }
  }

  Future<void> saveLastRead(LastReadEntity l) async {
    final map = {
      'type': l.type.name,
      'surahNumber': l.surahNumber,
      'ayahNumber': l.ayahNumber,
      'juz': l.juz,
      'page': l.page,
      'timestamp': l.timestamp.toIso8601String(),
    };
    await _prefs.setString(_keyLastRead, jsonEncode(map));
  }

  /// Migrate legacy reciter IDs (e.g. 'alafasy') to everyayah.com folder names.
  static String _normalizeReciterId(String id) {
    const legacy = {'alafasy': 'Alafasy_128kbps'};
    return legacy[id] ?? id;
  }
}
