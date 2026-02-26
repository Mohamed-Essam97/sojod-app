import 'package:get_it/get_it.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:hive_flutter/hive_flutter.dart';

import '../../features/quran/data/datasources/quran_remote_datasource.dart';
import '../../features/quran/data/repositories/quran_repository_impl.dart';
import '../../features/quran/domain/repositories/quran_repository.dart';
import '../../features/quran/domain/usecases/get_all_surahs.dart';
import '../../features/quran/domain/usecases/get_surah_ayahs.dart';
import '../../features/quran/domain/usecases/search_quran.dart';
import '../../features/quran/domain/usecases/get_ayah_audio_url.dart';

import '../../features/bookmarks/data/datasources/bookmark_local_datasource.dart';
import '../../features/bookmarks/data/repositories/bookmark_repository_impl.dart';
import '../../features/bookmarks/domain/repositories/bookmark_repository.dart';

import '../../features/settings/data/datasources/settings_local_datasource.dart';
import '../../features/settings/data/repositories/settings_repository_impl.dart';
import '../../features/settings/domain/repositories/settings_repository.dart';

import '../../features/quran/domain/usecases/get_page_ayahs.dart';
import '../../features/quran/domain/usecases/get_juz_ayahs.dart';

final sl = GetIt.instance;

Future<void> initDependencies() async {
  // External
  final prefs = await SharedPreferences.getInstance();
  sl.registerLazySingleton<SharedPreferences>(() => prefs);

  await Hive.initFlutter();
  await Hive.openBox<String>('bookmarks');

  // Datasources
  sl.registerLazySingleton<QuranRemoteDatasource>(() => QuranRemoteDatasource());
  sl.registerLazySingleton<BookmarkLocalDatasource>(
    () => BookmarkLocalDatasource(),
  );
  sl.registerLazySingleton<SettingsLocalDatasource>(
    () => SettingsLocalDatasource(sl<SharedPreferences>()),
  );

  // Repositories
  sl.registerLazySingleton<QuranRepository>(
    () => QuranRepositoryImpl(sl<QuranRemoteDatasource>()),
  );
  sl.registerLazySingleton<BookmarkRepository>(
    () => BookmarkRepositoryImpl(sl<BookmarkLocalDatasource>()),
  );
  sl.registerLazySingleton<SettingsRepository>(
    () => SettingsRepositoryImpl(sl<SettingsLocalDatasource>()),
  );

  // Use cases - Quran
  sl.registerLazySingleton(() => GetAllSurahs(sl<QuranRepository>()));
  sl.registerLazySingleton(() => GetSurahAyahs(sl<QuranRepository>()));
  sl.registerLazySingleton(() => GetPageAyahs(sl<QuranRepository>()));
  sl.registerLazySingleton(() => GetJuzAyahs(sl<QuranRepository>()));
  sl.registerLazySingleton(() => SearchQuran(sl<QuranRepository>()));
  sl.registerLazySingleton(() => GetAyahAudioUrl(sl<QuranRepository>()));
}
