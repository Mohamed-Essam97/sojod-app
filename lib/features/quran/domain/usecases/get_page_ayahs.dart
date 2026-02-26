import '../entities/ayah_entity.dart';
import '../repositories/quran_repository.dart';
import '../../../../core/utils/result.dart';

class GetPageAyahs {
  final QuranRepository _repository;

  GetPageAyahs(this._repository);

  Future<Result<List<AyahEntity>>> call(
    int page, {
    bool withTranslation = true,
    bool withTafsir = false,
  }) =>
      _repository.getPageAyahs(page, withTranslation: withTranslation, withTafsir: withTafsir);
}
