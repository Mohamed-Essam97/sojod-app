import 'package:flutter/material.dart';

class AppLocalizations {
  final Locale locale;

  AppLocalizations(this.locale);

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  static final Map<String, Map<String, String>> _localizedValues = {
    'en': {
      'app_name': 'Noor',
      'home': 'Home',
      'quran': 'Qur\'an',
      'search': 'Search',
      'bookmarks': 'Bookmarks',
      'settings': 'Settings',
      'continue_reading': 'Continue Reading',
      'daily_ayah': 'Daily Ayah',
      'surahs': 'Surahs',
      'juz': 'Juz',
      'pages': 'Pages',
      'surah': 'Surah',
      'ayah': 'Ayah',
      'tafsir': 'Tafsir',
      'translation': 'Translation',
      'copy': 'Copy',
      'share': 'Share',
      'bookmark': 'Bookmark',
      'unbookmark': 'Remove Bookmark',
      'play_audio': 'Play Audio',
      'pause_audio': 'Pause',
      'next': 'Next',
      'previous': 'Previous',
      'theme': 'Theme',
      'light': 'Light',
      'dark': 'Dark',
      'system': 'System',
      'font_size': 'Font Size',
      'reciter': 'Reciter',
      'language': 'Language',
      'arabic': 'Arabic',
      'english': 'English',
      'no_bookmarks': 'No bookmarks yet',
      'no_results': 'No results found',
      'copied': 'Copied to clipboard',
      'last_read': 'Last Read',
    },
    'ar': {
      'app_name': 'نور',
      'home': 'الرئيسية',
      'quran': 'القرآن',
      'search': 'بحث',
      'bookmarks': 'الإشارات المرجعية',
      'settings': 'الإعدادات',
      'continue_reading': 'متابعة القراءة',
      'daily_ayah': 'آية اليوم',
      'surahs': 'السور',
      'juz': 'الجزء',
      'pages': 'الصفحات',
      'surah': 'سورة',
      'ayah': 'آية',
      'tafsir': 'التفسير',
      'translation': 'الترجمة',
      'copy': 'نسخ',
      'share': 'مشاركة',
      'bookmark': 'إضافة إشارة',
      'unbookmark': 'إزالة الإشارة',
      'play_audio': 'تشغيل',
      'pause_audio': 'إيقاف',
      'next': 'التالي',
      'previous': 'السابق',
      'theme': 'المظهر',
      'light': 'فاتح',
      'dark': 'داكن',
      'system': 'النظام',
      'font_size': 'حجم الخط',
      'reciter': 'القارئ',
      'language': 'اللغة',
      'arabic': 'العربية',
      'english': 'الإنجليزية',
      'no_bookmarks': 'لا توجد إشارات مرجعية',
      'no_results': 'لا توجد نتائج',
      'copied': 'تم النسخ',
      'last_read': 'آخر قراءة',
    },
  };

  String translate(String key) {
    return _localizedValues[locale.languageCode]?[key] ??
        _localizedValues['en']![key]!;
  }

  bool get isArabic => locale.languageCode == 'ar';
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  bool isSupported(Locale locale) => ['en', 'ar'].contains(locale.languageCode);

  @override
  Future<AppLocalizations> load(Locale locale) async {
    return AppLocalizations(locale);
  }

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

extension AppLocalizationsX on BuildContext {
  AppLocalizations get l10n => AppLocalizations.of(this);
  String tr(String key) => AppLocalizations.of(this).translate(key);
}
