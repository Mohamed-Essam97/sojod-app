import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/di/injection.dart';
import '../../../../core/utils/result.dart';
import '../../../quran/domain/entities/ayah_entity.dart';
import '../../../quran/domain/usecases/search_quran.dart';

class SearchCubit extends Cubit<SearchState> {
  SearchCubit() : super(SearchState());

  final _searchQuran = sl<SearchQuran>();

  Future<void> search(String query) async {
    if (query.trim().isEmpty) {
      emit(SearchState(query: query, results: []));
      return;
    }
    emit(SearchState(query: query, loading: true));
    final result = await _searchQuran(query.trim(), limit: 50);
    result.when(
      success: (results) => emit(SearchState(query: query, results: results, loading: false)),
      error: (_) => emit(SearchState(query: query, loading: false)),
    );
  }
}

class SearchState {
  final String query;
  final List<AyahEntity> results;
  final bool loading;

  SearchState({
    this.query = '',
    this.results = const [],
    this.loading = false,
  });
}
