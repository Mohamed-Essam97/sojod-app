import '../entities/ayah_entity.dart';
import '../entities/surah_entity.dart';
import '../../../../core/utils/result.dart';

abstract class QuranRepository {
  Future<Result<List<SurahEntity>>> getAllSurahs();
  Future<Result<List<AyahEntity>>> getSurahAyahs(int surahNumber, {bool withTranslation = true, bool withTafsir = false});
  Future<Result<List<AyahEntity>>> getPageAyahs(int page, {bool withTranslation = true, bool withTafsir = false});
  Future<Result<List<AyahEntity>>> getJuzAyahs(int juz, {bool withTranslation = true, bool withTafsir = false});
  Future<Result<AyahEntity>> getAyah(int surahNumber, int ayahNumber, {bool withTranslation = true, bool withTafsir = false});
  Future<Result<List<AyahEntity>>> search(String query, {int limit = 50});
  Future<Result<String>> getAyahAudioUrl(int surahNumber, int ayahNumber, String reciterId);
  Future<Result<Map<String, String>>> getReciters();
}
