import '../repositories/quran_repository.dart';
import '../../../../core/utils/result.dart';

class GetAyahAudioUrl {
  final QuranRepository _repository;

  GetAyahAudioUrl(this._repository);

  Future<Result<String>> call(int surahNumber, int ayahNumber, String reciterId) =>
      _repository.getAyahAudioUrl(surahNumber, ayahNumber, reciterId);
}
