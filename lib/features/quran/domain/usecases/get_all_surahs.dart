import '../entities/surah_entity.dart';
import '../repositories/quran_repository.dart';
import '../../../../core/utils/result.dart';

class GetAllSurahs {
  final QuranRepository _repository;

  GetAllSurahs(this._repository);

  Future<Result<List<SurahEntity>>> call() => _repository.getAllSurahs();
}
