import 'package:equatable/equatable.dart';

class AyahEntity extends Equatable {
  final int id;
  final int surahNumber;
  final String text;
  final String? translation;
  final String? tafsir;
  final int page;
  final int juz;
  final bool isSajda;

  const AyahEntity({
    required this.id,
    required this.surahNumber,
    required this.text,
    this.translation,
    this.tafsir,
    required this.page,
    required this.juz,
    this.isSajda = false,
  });

  String get surahAyahKey => '$surahNumber:$id';

  @override
  List<Object?> get props => [id, surahNumber, text, translation, tafsir, page, juz, isSajda];
}
