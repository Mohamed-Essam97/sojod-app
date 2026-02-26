import 'package:equatable/equatable.dart';

enum LastReadType { surah, juz, page }

class LastReadEntity extends Equatable {
  final LastReadType type;
  final int surahNumber;
  final int ayahNumber;
  final int? juz;
  final int? page;
  final DateTime timestamp;

  const LastReadEntity({
    required this.type,
    required this.surahNumber,
    required this.ayahNumber,
    this.juz,
    this.page,
    required this.timestamp,
  });

  @override
  List<Object?> get props => [type, surahNumber, ayahNumber, juz, page, timestamp];
}
