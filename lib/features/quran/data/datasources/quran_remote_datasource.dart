import 'package:quran_with_tafsir/quran_with_tafsir.dart';
import '../../domain/entities/ayah_entity.dart';
import '../../domain/entities/surah_entity.dart';

/// Datasource using quran_with_tafsir package (offline, no network)
class QuranRemoteDatasource {
  final QuranService _service = QuranService.instance;

  List<SurahEntity> getAllSurahs() {
    final surahs = _service.getAllSurahs();
    return surahs
        .map((s) => SurahEntity(
              number: s.number,
              nameArabic: s.nameAr,
              nameEnglish: s.nameEn,
              ayahCount: s.ayahCount,
              isMeccan: s.isMeccan,
            ))
        .toList();
  }

  List<AyahEntity> getSurahAyahs(
    int surahNumber, {
    bool withTranslation = true,
    bool withTafsir = false,
  }) {
    final surah = _service.getSurah(surahNumber);
    final tafsirMap = withTafsir ? _service.getTafsir(surahNumber) : null;
    Map<int, String>? translationMap;
    if (withTranslation) {
      final enSurah = _service.getSurah(surahNumber, language: QuranLanguage.english);
      translationMap = {for (var v in enSurah.verses) v.id: v.text};
    }

    return surah.verses.map((v) {
      return AyahEntity(
        id: v.id,
        surahNumber: v.surahNumber,
        text: v.text,
        translation: translationMap?[v.id],
        tafsir: tafsirMap?[v.id],
        page: v.page,
        juz: v.juz,
        isSajda: v.isSajda,
      );
    }).toList();
  }

  List<AyahEntity> getPageAyahs(
    int page, {
    bool withTranslation = true,
    bool withTafsir = false,
  }) {
    final ayahs = _service.getPage(page);
    return _mapAyahList(ayahs, withTranslation: withTranslation, withTafsir: withTafsir);
  }

  List<AyahEntity> getJuzAyahs(
    int juz, {
    bool withTranslation = true,
    bool withTafsir = false,
  }) {
    final ayahs = _service.getJuz(juz);
    return _mapAyahList(ayahs, withTranslation: withTranslation, withTafsir: withTafsir);
  }

  AyahEntity getAyah(
    int surahNumber,
    int ayahNumber, {
    bool withTranslation = true,
    bool withTafsir = false,
  }) {
    final ayah = _service.getAyah(surahNumber, ayahNumber);
    return _mapAyah(ayah, withTranslation: withTranslation, withTafsir: withTafsir);
  }

  Future<List<AyahEntity>> searchAsync(String query, {int limit = 50}) async {
    final results = await _service.searchAsync(query);
    return _mapAyahList(results, withTranslation: true).take(limit).toList();
  }

  String getAyahAudioUrl(int surahNumber, int ayahNumber, String reciterIdentifier) {
    return _service.getAudioUrl(surahNumber, ayahNumber, reciterIdentifier: reciterIdentifier);
  }

  Map<String, String> getReciters() => Reciters.displayNames;

  List<AyahEntity> _mapAyahList(
    List<Ayah> ayahs, {
    bool withTranslation = true,
    bool withTafsir = false,
  }) {
    final surahNumbers = ayahs.map((a) => a.surahNumber).toSet();
    final Map<int, Map<int, String>> translationBySurah = {};
    final Map<int, Map<int, String>> tafsirBySurah = {};
    if (withTranslation) {
      for (final sn in surahNumbers) {
        final enSurah = _service.getSurah(sn, language: QuranLanguage.english);
        translationBySurah[sn] = {for (var v in enSurah.verses) v.id: v.text};
      }
    }
    if (withTafsir) {
      for (final sn in surahNumbers) {
        tafsirBySurah[sn] = _service.getTafsir(sn);
      }
    }
    return ayahs.map((v) {
      return AyahEntity(
        id: v.id,
        surahNumber: v.surahNumber,
        text: v.text,
        translation: translationBySurah[v.surahNumber]?[v.id],
        tafsir: tafsirBySurah[v.surahNumber]?[v.id],
        page: v.page,
        juz: v.juz,
        isSajda: v.isSajda,
      );
    }).toList();
  }

  AyahEntity _mapAyah(
    Ayah ayah, {
    bool withTranslation = true,
    bool withTafsir = false,
  }) {
    String? translationText;
    if (withTranslation) {
      final enAyah = _service.getAyah(ayah.surahNumber, ayah.id);
      translationText = enAyah.text;
    }
    String? tafsirText;
    if (withTafsir) {
      final tafsirMap = _service.getTafsir(ayah.surahNumber);
      tafsirText = tafsirMap[ayah.id];
    }
    return AyahEntity(
      id: ayah.id,
      surahNumber: ayah.surahNumber,
      text: ayah.text,
      translation: translationText,
      tafsir: tafsirText,
      page: ayah.page,
      juz: ayah.juz,
      isSajda: ayah.isSajda,
    );
  }
}
