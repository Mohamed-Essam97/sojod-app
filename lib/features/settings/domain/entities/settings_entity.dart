import 'package:equatable/equatable.dart';

enum ThemeModeEnum { light, dark, system }

class SettingsEntity extends Equatable {
  final ThemeModeEnum themeMode;
  final double quranFontSize;
  final String reciterId;
  final String locale; // 'en' or 'ar'

  const SettingsEntity({
    this.themeMode = ThemeModeEnum.system,
    this.quranFontSize = 24.0,
    this.reciterId = 'Alafasy_128kbps',
    this.locale = 'en',
  });

  SettingsEntity copyWith({
    ThemeModeEnum? themeMode,
    double? quranFontSize,
    String? reciterId,
    String? locale,
  }) {
    return SettingsEntity(
      themeMode: themeMode ?? this.themeMode,
      quranFontSize: quranFontSize ?? this.quranFontSize,
      reciterId: reciterId ?? this.reciterId,
      locale: locale ?? this.locale,
    );
  }

  @override
  List<Object?> get props => [themeMode, quranFontSize, reciterId, locale];
}
