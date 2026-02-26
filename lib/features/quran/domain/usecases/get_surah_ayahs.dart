import '../entities/ayah_entity.dart';
import '../repositories/quran_repository.dart';
import '../../../../core/utils/result.dart';

class GetSurahAyahs {
  final QuranRepository _repository;

  GetSurahAyahs(this._repository);

  Future<Result<List<AyahEntity>>> call(
    int surahNumber, {
    bool withTranslation = true,
    bool withTafsir = false,
  }) =>
      _repository.getSurahAyahs(surahNumber, withTranslation: withTranslation, withTafsir: withTafsir);
}
