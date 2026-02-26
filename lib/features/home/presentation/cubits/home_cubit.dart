import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:quran_with_tafsir/quran_with_tafsir.dart';

import '../../../../core/di/injection.dart';
import '../../../../core/utils/result.dart';
import '../../../quran/domain/entities/ayah_entity.dart';
import '../../../settings/domain/repositories/settings_repository.dart';

class HomeCubit extends Cubit<HomeState> {
  HomeCubit() : super(HomeState());

  final _settingsRepo = sl<SettingsRepository>();
  final _quranService = QuranService.instance;

  Future<void> load() async {
    final lastReadResult = await _settingsRepo.getLastRead();
    lastReadResult.when(
      success: (lastRead) {
        if (lastRead != null) {
          final nameAr = _quranService.getSurahNameArabic(lastRead.surahNumber);
          final nameEn = _quranService.getSurahNameEnglish(lastRead.surahNumber);
          final ayah = _quranService.getAyah(lastRead.surahNumber, lastRead.ayahNumber);
          final preview = ayah.text.length > 60 ? '${ayah.text.substring(0, 60)}...' : ayah.text;
          emit(state.copyWith(
            lastRead: LastReadInfo(
              surahNumber: lastRead.surahNumber,
              ayahNumber: lastRead.ayahNumber,
              surahName: '$nameAr / $nameEn',
              ayahPreview: preview,
            ),
          ));
        }
      },
      error: (_) {},
    );

    final ayah = _getDailyAyah();
    emit(state.copyWith(dailyAyah: ayah));
  }

  AyahEntity _getDailyAyah() {
    final now = DateTime.now();
    final dayOfYear = now.difference(DateTime(now.year, 1, 1)).inDays;
    final index = dayOfYear % 6236;
    int count = 0;
    for (var s = 1; s <= 114; s++) {
      final verses = _quranService.getVerseCount(s);
      if (count + verses > index) {
        final ayahNum = index - count + 1;
        final ayah = _quranService.getAyah(s, ayahNum);
        final enSurah = _quranService.getSurah(s, language: QuranLanguage.english);
        final enVerse = enSurah.verses.firstWhere((v) => v.id == ayahNum);
        return AyahEntity(
          id: ayah.id,
          surahNumber: ayah.surahNumber,
          text: ayah.text,
          translation: enVerse.text,
          page: ayah.page,
          juz: ayah.juz,
          isSajda: ayah.isSajda,
        );
      }
      count += verses;
    }
    final a = _quranService.getAyah(1, 1);
    final es = _quranService.getSurah(1, language: QuranLanguage.english);
    final firstEn = es.verses.first;
    return AyahEntity(
      id: 1,
      surahNumber: 1,
      text: a.text,
      translation: firstEn.text,
      page: 1,
      juz: 1,
      isSajda: false,
    );
  }
}

class HomeState {
  final LastReadInfo? lastRead;
  final AyahEntity? dailyAyah;

  HomeState({this.lastRead, this.dailyAyah});

  HomeState copyWith({LastReadInfo? lastRead, AyahEntity? dailyAyah}) {
    return HomeState(
      lastRead: lastRead ?? this.lastRead,
      dailyAyah: dailyAyah ?? this.dailyAyah,
    );
  }
}

class LastReadInfo {
  final int surahNumber;
  final int ayahNumber;
  final String surahName;
  final String ayahPreview;

  LastReadInfo({
    required this.surahNumber,
    required this.ayahNumber,
    required this.surahName,
    required this.ayahPreview,
  });
}
