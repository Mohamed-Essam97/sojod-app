import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:quran_with_tafsir/quran_with_tafsir.dart';

import '../../../../core/di/injection.dart';
import '../../../../core/utils/result.dart';
import '../../domain/entities/ayah_entity.dart';
import '../../domain/usecases/get_surah_ayahs.dart';
import '../../domain/usecases/get_page_ayahs.dart';
import '../../domain/usecases/get_juz_ayahs.dart';
import '../../../settings/domain/entities/last_read_entity.dart';

class ReaderCubit extends Cubit<ReaderState> {
  ReaderCubit() : super(ReaderState());

  final _getSurahAyahs = sl<GetSurahAyahs>();
  final _getPageAyahs = sl<GetPageAyahs>();
  final _getJuzAyahs = sl<GetJuzAyahs>();
  final _quranService = QuranService.instance;

  Future<void> load({
    required int surahNumber,
    required int ayahNumber,
    int? page,
    int? juz,
  }) async {
    emit(state.copyWith(loading: true));
    Result<List<AyahEntity>> result;
    String surahName;

    if (page != null) {
      result = await _getPageAyahs(page, withTranslation: true, withTafsir: true);
      surahName = 'Page $page';
    } else if (juz != null) {
      result = await _getJuzAyahs(juz, withTranslation: true, withTafsir: true);
      surahName = 'Juz $juz';
    } else {
      result = await _getSurahAyahs(surahNumber, withTranslation: true, withTafsir: true);
      final nameAr = _quranService.getSurahNameArabic(surahNumber);
      final nameEn = _quranService.getSurahNameEnglish(surahNumber);
      surahName = '$nameAr / $nameEn';
    }

    result.when(
      success: (ayahs) {
        final lastRead = LastReadEntity(
          type: page != null
              ? LastReadType.page
              : juz != null
                  ? LastReadType.juz
                  : LastReadType.surah,
          surahNumber: ayahs.isNotEmpty ? ayahs.first.surahNumber : surahNumber,
          ayahNumber: ayahs.isNotEmpty ? ayahs.first.id : ayahNumber,
          juz: juz,
          page: page,
          timestamp: DateTime.now(),
        );
        emit(state.copyWith(
          ayahs: ayahs,
          surahName: surahName,
          loading: false,
          lastReadEntity: lastRead,
          shouldSaveLastRead: true,
        ));
      },
      error: (_) => emit(state.copyWith(loading: false)),
    );
  }
}

class ReaderState {
  final List<AyahEntity> ayahs;
  final String surahName;
  final bool loading;
  final LastReadEntity? lastReadEntity;
  final bool shouldSaveLastRead;

  ReaderState({
    this.ayahs = const [],
    this.surahName = '',
    this.loading = true,
    this.lastReadEntity,
    this.shouldSaveLastRead = false,
  });

  ReaderState copyWith({
    List<AyahEntity>? ayahs,
    String? surahName,
    bool? loading,
    LastReadEntity? lastReadEntity,
    bool? shouldSaveLastRead,
  }) {
    return ReaderState(
      ayahs: ayahs ?? this.ayahs,
      surahName: surahName ?? this.surahName,
      loading: loading ?? this.loading,
      lastReadEntity: lastReadEntity ?? this.lastReadEntity,
      shouldSaveLastRead: shouldSaveLastRead ?? this.shouldSaveLastRead,
    );
  }
}
