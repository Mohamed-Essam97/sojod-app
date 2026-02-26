import '../../domain/entities/ayah_entity.dart';
import '../../domain/entities/surah_entity.dart';
import '../../domain/repositories/quran_repository.dart';
import '../datasources/quran_remote_datasource.dart';
import '../../../../core/utils/result.dart';
import '../../../../core/utils/failures.dart';

class QuranRepositoryImpl implements QuranRepository {
  final QuranRemoteDatasource _datasource;

  QuranRepositoryImpl(this._datasource);

  @override
  Future<Result<List<SurahEntity>>> getAllSurahs() async {
    try {
      final surahs = _datasource.getAllSurahs();
      return Success(surahs);
    } catch (e) {
      return Error(UnknownFailure(e.toString()));
    }
  }

  @override
  Future<Result<List<AyahEntity>>> getSurahAyahs(
    int surahNumber, {
    bool withTranslation = true,
    bool withTafsir = false,
  }) async {
    try {
      final ayahs = _datasource.getSurahAyahs(
        surahNumber,
        withTranslation: withTranslation,
        withTafsir: withTafsir,
      );
      return Success(ayahs);
    } catch (e) {
      return Error(UnknownFailure(e.toString()));
    }
  }

  @override
  Future<Result<List<AyahEntity>>> getPageAyahs(
    int page, {
    bool withTranslation = true,
    bool withTafsir = false,
  }) async {
    try {
      final ayahs = _datasource.getPageAyahs(
        page,
        withTranslation: withTranslation,
        withTafsir: withTafsir,
      );
      return Success(ayahs);
    } catch (e) {
      return Error(UnknownFailure(e.toString()));
    }
  }

  @override
  Future<Result<List<AyahEntity>>> getJuzAyahs(
    int juz, {
    bool withTranslation = true,
    bool withTafsir = false,
  }) async {
    try {
      final ayahs = _datasource.getJuzAyahs(
        juz,
        withTranslation: withTranslation,
        withTafsir: withTafsir,
      );
      return Success(ayahs);
    } catch (e) {
      return Error(UnknownFailure(e.toString()));
    }
  }

  @override
  Future<Result<AyahEntity>> getAyah(
    int surahNumber,
    int ayahNumber, {
    bool withTranslation = true,
    bool withTafsir = false,
  }) async {
    try {
      final ayah = _datasource.getAyah(
        surahNumber,
        ayahNumber,
        withTranslation: withTranslation,
        withTafsir: withTafsir,
      );
      return Success(ayah);
    } catch (e) {
      return Error(UnknownFailure(e.toString()));
    }
  }

  @override
  Future<Result<List<AyahEntity>>> search(String query, {int limit = 50}) async {
    try {
      final results = await _datasource.searchAsync(query, limit: limit);
      return Success(results);
    } catch (e) {
      return Error(UnknownFailure(e.toString()));
    }
  }

  @override
  Future<Result<String>> getAyahAudioUrl(
    int surahNumber,
    int ayahNumber,
    String reciterId,
  ) async {
    try {
      final url = _datasource.getAyahAudioUrl(surahNumber, ayahNumber, reciterId);
      return Success(url);
    } catch (e) {
      return Error(UnknownFailure(e.toString()));
    }
  }

  @override
  Future<Result<Map<String, String>>> getReciters() async {
    try {
      final reciters = _datasource.getReciters();
      return Success(reciters);
    } catch (e) {
      return Error(UnknownFailure(e.toString()));
    }
  }
}
