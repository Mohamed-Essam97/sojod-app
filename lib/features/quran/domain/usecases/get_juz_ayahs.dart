import '../entities/ayah_entity.dart';
import '../repositories/quran_repository.dart';
import '../../../../core/utils/result.dart';

class GetJuzAyahs {
  final QuranRepository _repository;

  GetJuzAyahs(this._repository);

  Future<Result<List<AyahEntity>>> call(
    int juz, {
    bool withTranslation = true,
    bool withTafsir = false,
  }) =>
      _repository.getJuzAyahs(juz, withTranslation: withTranslation, withTafsir: withTafsir);
}
