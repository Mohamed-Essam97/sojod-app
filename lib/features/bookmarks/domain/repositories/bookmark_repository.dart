import '../entities/bookmark_entity.dart';
import '../../../quran/domain/entities/ayah_entity.dart';
import '../../../../core/utils/result.dart';

abstract class BookmarkRepository {
  Future<Result<List<BookmarkEntity>>> getAllBookmarks();
  Future<Result<void>> addBookmark(AyahEntity ayah);
  Future<Result<void>> removeBookmark(String surahAyahKey);
  Future<Result<bool>> isBookmarked(String surahAyahKey);
}
