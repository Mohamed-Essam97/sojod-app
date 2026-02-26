import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/di/injection.dart';
import '../../../../core/utils/result.dart';
import '../../domain/entities/surah_entity.dart';
import '../../domain/usecases/get_all_surahs.dart';

class QuranListCubit extends Cubit<QuranListState> {
  QuranListCubit() : super(QuranListState());

  final _getAllSurahs = sl<GetAllSurahs>();

  Future<void> load(int tabIndex) async {
    if (tabIndex != 0) {
      emit(state.copyWith(loading: false));
      return;
    }
    emit(state.copyWith(loading: true));
    final result = await _getAllSurahs();
    result.when(
      success: (surahs) => emit(state.copyWith(surahs: surahs, loading: false)),
      error: (_) => emit(state.copyWith(loading: false)),
    );
  }
}

class QuranListState {
  final List<SurahEntity> surahs;
  final bool loading;

  QuranListState({this.surahs = const [], this.loading = false});

  QuranListState copyWith({List<SurahEntity>? surahs, bool? loading}) {
    return QuranListState(
      surahs: surahs ?? this.surahs,
      loading: loading ?? this.loading,
    );
  }
}
