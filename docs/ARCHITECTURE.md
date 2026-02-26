# Noor — Clean Architecture & Design System

## 1. Design System

### Tokens (Light/Dark)

| Token | Light | Dark |
|-------|-------|------|
| Primary | `#0D7377` (teal) | `#14A3A8` |
| Surface | `#F8FAF9` | `#0F1419` |
| Background | `#F0F5F4` | `#0A0F12` |
| Card | `#FFFFFF` | `#151E26` |
| Text Primary | `#1A2E2A` | `#E8EDEC` |
| Text Secondary | `#5A6E6A` | `#9BA8A5` |

### Typography

- **Quran**: `QuranFont` (KFG Hafs Uthmanic Script)
- **Tafsir**: `TafsirFont` (Amiri Quran)
- **UI**: Roboto (default)

### Spacing

- XS: 4, SM: 8, MD: 16, LG: 24, XL: 32, XXL: 48
- Radius: SM 8, MD 12, LG 16, XL 24

## 2. Navigation Map

```
Bottom Nav (5 tabs)
├── Home (/)
│   ├── Continue Reading → Reader
│   ├── Daily Ayah → Reader
│   └── Shortcuts → Qur'an / Search / Bookmarks
├── Qur'an (/quran)
│   ├── Tab: Surah → Reader(surah, ayah=1)
│   ├── Tab: Juz → Reader(juz)
│   └── Tab: Pages → Reader(page)
├── Search (/search) → Reader(surah, ayah) on result tap
├── Bookmarks (/bookmarks) → Ayah Details Sheet → Reader
└── Settings (/settings)

Reader (/reader?surah=&ayah=&page=&juz=) — full screen, no bottom nav
Ayah Details — Modal bottom sheet
Audio Mini Player — Fixed at bottom when playing
```

## 3. Clean Architecture Layers

### Quran Feature

```
domain/
  entities/     AyahEntity, SurahEntity
  repositories/ QuranRepository (abstract)
  usecases/     GetAllSurahs, GetSurahAyahs, GetPageAyahs, GetJuzAyahs, SearchQuran, GetAyahAudioUrl

data/
  datasources/  QuranRemoteDatasource (wraps QuranService from quran_with_tafsir)
  repositories/ QuranRepositoryImpl

presentation/
  screens/      QuranTabScreen, ReaderScreen
  cubits/       QuranListCubit, ReaderCubit
  widgets/      AyahDetailsSheet
```

### Rules

- **UI**: No business logic; only calls Cubit methods
- **Cubit**: Calls use cases only
- **Use case**: Mediates between presentation and repository
- **Repository**: Returns domain entities; implementation in data layer
- **DataSource**: Uses quran_with_tafsir package directly

## 4. Local Persistence

- **SharedPreferences**: Settings (theme, font size, reciter, locale), Last read (surah/ayah/page/juz)
- **Hive**: Bookmarks (ayah key + JSON)

## 5. DI Setup (get_it)

```dart
// Datasources
QuranRemoteDatasource, BookmarkLocalDatasource, SettingsLocalDatasource

// Repositories
QuranRepository → QuranRepositoryImpl
BookmarkRepository → BookmarkRepositoryImpl
SettingsRepository → SettingsRepositoryImpl

// Use cases (Quran)
GetAllSurahs, GetSurahAyahs, GetPageAyahs, GetJuzAyahs, SearchQuran, GetAyahAudioUrl
```
