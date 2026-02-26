# Noor (نور) — Qur'an with Tafsir

A beautiful Islamic Flutter app for reading the Qur'an with Tafsir Al-Muyassar, translation, search, and audio. Built with Clean Architecture and the `quran_with_tafsir` package.

## App Name Options (chosen: **Noor**)

| Arabic | English | Meaning |
|--------|---------|---------|
| **نور** | **Noor** | Light |
| هدى | Huda | Guidance |
| آيات | Ayat | Verses |
| نور القرآن | Noor Al-Quran | Light of the Qur'an |
| تلاوة | Tilawa | Recitation |
| زاد | Zad | Provision |
| بصائر | Basa'ir | Insights |
| معين | Ma'in | Spring (of knowledge) |
| رحمة | Rahma | Mercy |

## Features (MVP)

- **Qur'an Reading**: Browse by Surah, Juz, or Page (1–604)
- **Reader**: Arabic text, translation, Tafsir Al-Muyassar toggle
- **Ayah Details**: Bottom sheet with copy, share, bookmark, play audio
- **Search**: Full-text search using `searchAsync()` from quran_with_tafsir
- **Audio**: 40+ reciters, play/pause, next/previous ayah via `just_audio`
- **Bookmarks**: Save ayahs locally (Hive)
- **Last Read**: Resume where you left off
- **Settings**: Theme (Light/Dark/System), font size, reciter, language (Arabic/English)
- **Localization**: RTL support for Arabic

## Tech Stack

- **State**: flutter_bloc (Cubit)
- **Navigation**: go_router
- **DI**: get_it
- **Audio**: just_audio
- **Storage**: shared_preferences (settings/last read) + hive (bookmarks)
- **Localization**: flutter_localizations + intl

## Getting Started

```bash
flutter pub get
flutter run
```

## Project Structure (Clean Architecture)

```
lib/
├── core/
│   ├── theme/           # Design tokens, AppTheme (light/dark)
│   ├── routing/         # go_router setup
│   ├── di/              # get_it dependency injection
│   ├── localization/    # AppLocalizations (ar/en)
│   └── utils/           # Result, Failure
├── features/
│   ├── quran/           # Data (datasource, repo), Domain (entities, usecases), Presentation (screens, cubits)
│   ├── audio/           # Player cubit + mini player UI
│   ├── bookmarks/       # Hive storage, bookmark repo
│   ├── settings/        # SharedPreferences, theme/locale/reciter
│   ├── search/          # Search cubit + screen
│   └── home/            # Home screen + cubit
└── main.dart
```

## quran_with_tafsir Integration Examples

```dart
// Get surah list
final surahs = QuranService.instance.getAllSurahs();

// Get ayahs for a surah
final surah = QuranService.instance.getSurah(1, language: QuranLanguage.english);

// Get page ayahs
final pageAyahs = QuranService.instance.getPage(1);

// Get juz ayahs
final juzAyahs = QuranService.instance.getJuz(1);

// Get tafsir
final tafsir = QuranService.instance.getTafsir(1); // Map<int, String>

// Search
final results = await QuranService.instance.searchAsync('الحمد');

// Audio URL
final url = QuranService.instance.getAudioUrl(1, 1, reciterIdentifier: Reciters.alafasy);
```

## License

MIT
# sojod-app
