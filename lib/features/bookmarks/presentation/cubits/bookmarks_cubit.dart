import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/di/injection.dart';
import '../../../../core/utils/result.dart';
import '../../domain/entities/bookmark_entity.dart';
import '../../domain/repositories/bookmark_repository.dart';

class BookmarksCubit extends Cubit<BookmarksState> {
  BookmarksCubit() : super(BookmarksState());

  final _repo = sl<BookmarkRepository>();

  Future<void> load() async {
    emit(state.copyWith(loading: true));
    final result = await _repo.getAllBookmarks();
    result.when(
      success: (list) => emit(state.copyWith(bookmarks: list, loading: false)),
      error: (_) => emit(state.copyWith(loading: false)),
    );
  }

  Future<void> remove(String id) async {
    await _repo.removeBookmark(id);
    load();
  }
}

class BookmarksState {
  final List<BookmarkEntity> bookmarks;
  final bool loading;

  BookmarksState({this.bookmarks = const [], this.loading = false});

  BookmarksState copyWith({List<BookmarkEntity>? bookmarks, bool? loading}) {
    return BookmarksState(
      bookmarks: bookmarks ?? this.bookmarks,
      loading: loading ?? this.loading,
    );
  }
}
