import 'package:equatable/equatable.dart';
import '../../../quran/domain/entities/ayah_entity.dart';

class BookmarkEntity extends Equatable {
  final String id;
  final AyahEntity ayah;
  final DateTime createdAt;

  const BookmarkEntity({
    required this.id,
    required this.ayah,
    required this.createdAt,
  });

  @override
  List<Object?> get props => [id, ayah, createdAt];
}
