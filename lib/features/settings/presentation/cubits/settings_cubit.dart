import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/di/injection.dart';
import '../../../../core/theme/app_tokens.dart';
import '../../../../core/utils/result.dart';
import '../../domain/entities/settings_entity.dart';
import '../../domain/repositories/settings_repository.dart';
import '../../../quran/domain/repositories/quran_repository.dart';

class SettingsCubit extends Cubit<SettingsState> {
  SettingsCubit() : super(SettingsState());

  final _repo = sl<SettingsRepository>();
  final _themeController = StreamController<ThemeModeEnum>.broadcast();
  Stream<ThemeModeEnum> get themeStream => _themeController.stream;

  bool setTheme(ThemeModeEnum mode) {
    emit(state.copyWith(themeMode: mode, themeChanged: true));
    _saveAndNotifyTheme(mode);
    return true;
  }

  bool setFontSize(double size) {
    emit(state.copyWith(fontSize: size));
    _save();
    return true;
  }

  bool setReciter(String id) {
    emit(state.copyWith(reciterId: id));
    _save();
    return true;
  }

  bool setLocale(String locale) {
    emit(state.copyWith(locale: locale));
    _save();
    return true;
  }

  Future<void> load() async {
    final result = await _repo.getSettings();
    result.when(
      success: (s) => emit(SettingsState(
        themeMode: s.themeMode,
        fontSize: s.quranFontSize,
        reciterId: s.reciterId,
        locale: s.locale,
        reciters: {}, // loaded separately
      )),
      error: (_) {},
    );
    _loadReciters();
  }

  Future<void> _loadReciters() async {
    final reciters = (await sl<QuranRepository>().getReciters()).when(
      success: (r) => r,
      error: (_) => <String, String>{},
    );
    emit(state.copyWith(reciters: reciters));
  }

  Future<void> _save() async {
    final s = SettingsEntity(
      themeMode: state.themeMode,
      quranFontSize: state.fontSize,
      reciterId: state.reciterId,
      locale: state.locale,
    );
    await _repo.saveSettings(s);
  }

  Future<void> _saveAndNotifyTheme(ThemeModeEnum mode) async {
    final s = SettingsEntity(
      themeMode: mode,
      quranFontSize: state.fontSize,
      reciterId: state.reciterId,
      locale: state.locale,
    );
    await _repo.saveSettings(s);
    _themeController.add(mode);
  }

  @override
  Future<void> close() {
    _themeController.close();
    return super.close();
  }
}

class SettingsState {
  final ThemeModeEnum themeMode;
  final double fontSize;
  final String reciterId;
  final String locale;
  final Map<String, String> reciters;
  final bool themeChanged;

  SettingsState({
    this.themeMode = ThemeModeEnum.system,
    this.fontSize = AppTokens.quranFontSizeDefault,
    this.reciterId = 'Alafasy_128kbps',
    this.locale = 'en',
    this.reciters = const {},
    this.themeChanged = false,
  });

  SettingsState copyWith({
    ThemeModeEnum? themeMode,
    double? fontSize,
    String? reciterId,
    String? locale,
    Map<String, String>? reciters,
    bool? themeChanged,
  }) {
    return SettingsState(
      themeMode: themeMode ?? this.themeMode,
      fontSize: fontSize ?? this.fontSize,
      reciterId: reciterId ?? this.reciterId,
      locale: locale ?? this.locale,
      reciters: reciters ?? this.reciters,
      themeChanged: themeChanged ?? this.themeChanged,
    );
  }
}
