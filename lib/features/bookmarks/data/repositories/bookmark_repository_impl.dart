import '../../domain/entities/bookmark_entity.dart';
import '../../domain/repositories/bookmark_repository.dart';
import '../../../quran/domain/entities/ayah_entity.dart';
import '../datasources/bookmark_local_datasource.dart';
import '../../../../core/utils/result.dart';
import '../../../../core/utils/failures.dart';

class BookmarkRepositoryImpl implements BookmarkRepository {
  final BookmarkLocalDatasource _datasource;

  BookmarkRepositoryImpl(this._datasource);

  @override
  Future<Result<List<BookmarkEntity>>> getAllBookmarks() async {
    try {
      final list = await _datasource.getAll();
      return Success(list);
    } catch (e) {
      return Error(CacheFailure(e.toString()));
    }
  }

  @override
  Future<Result<void>> addBookmark(AyahEntity ayah) async {
    try {
      await _datasource.add(ayah);
      return Success.unit;
    } catch (e) {
      return Error(CacheFailure(e.toString()));
    }
  }

  @override
  Future<Result<void>> removeBookmark(String surahAyahKey) async {
    try {
      await _datasource.remove(surahAyahKey);
      return Success.unit;
    } catch (e) {
      return Error(CacheFailure(e.toString()));
    }
  }

  @override
  Future<Result<bool>> isBookmarked(String surahAyahKey) async {
    try {
      final isB = await _datasource.isBookmarked(surahAyahKey);
      return Success(isB);
    } catch (e) {
      return Error(CacheFailure(e.toString()));
    }
  }
}
