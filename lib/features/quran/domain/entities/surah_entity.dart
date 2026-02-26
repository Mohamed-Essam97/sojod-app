import 'package:equatable/equatable.dart';

class SurahEntity extends Equatable {
  final int number;
  final String nameArabic;
  final String nameEnglish;
  final int ayahCount;
  final bool isMeccan;

  const SurahEntity({
    required this.number,
    required this.nameArabic,
    required this.nameEnglish,
    required this.ayahCount,
    required this.isMeccan,
  });

  @override
  List<Object?> get props => [number, nameArabic, nameEnglish, ayahCount, isMeccan];
}
