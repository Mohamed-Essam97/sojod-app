import '../entities/ayah_entity.dart';
import '../repositories/quran_repository.dart';
import '../../../../core/utils/result.dart';

class SearchQuran {
  final QuranRepository _repository;

  SearchQuran(this._repository);

  Future<Result<List<AyahEntity>>> call(String query, {int limit = 50}) =>
      _repository.search(query, limit: limit);
}
