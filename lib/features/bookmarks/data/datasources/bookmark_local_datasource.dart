import 'dart:convert';

import 'package:hive_flutter/hive_flutter.dart';
import '../../domain/entities/bookmark_entity.dart';
import '../../../quran/domain/entities/ayah_entity.dart';

const _boxName = 'bookmarks';

class BookmarkLocalDatasource {
  Box<String>? _box;

  Future<Box<String>> _getBox() async {
    _box ??= await Hive.openBox<String>(_boxName);
    return _box!;
  }

  Future<List<BookmarkEntity>> getAll() async {
    final box = await _getBox();
    final list = <BookmarkEntity>[];
    for (final key in box.keys) {
      final json = box.get(key);
      if (json != null) {
        final entity = _fromJson(jsonDecode(json) as Map<String, dynamic>, key as String);
        if (entity != null) list.add(entity);
      }
    }
    list.sort((a, b) => b.createdAt.compareTo(a.createdAt));
    return list;
  }

  Future<void> add(AyahEntity ayah) async {
    final box = await _getBox();
    final key = ayah.surahAyahKey;
    if (box.containsKey(key)) return;
    await box.put(key, jsonEncode(_toMap(ayah)));
  }

  Future<void> remove(String surahAyahKey) async {
    final box = await _getBox();
    await box.delete(surahAyahKey);
  }

  Future<bool> isBookmarked(String surahAyahKey) async {
    final box = await _getBox();
    return box.containsKey(surahAyahKey);
  }

  Map<String, dynamic> _toMap(AyahEntity ayah) {
    return {
      'id': ayah.id,
      'surahNumber': ayah.surahNumber,
      'text': ayah.text,
      'translation': ayah.translation,
      'tafsir': ayah.tafsir,
      'page': ayah.page,
      'juz': ayah.juz,
      'isSajda': ayah.isSajda,
      'createdAt': DateTime.now().toIso8601String(),
    };
  }

  BookmarkEntity? _fromJson(Map<String, dynamic> map, String id) {
    try {
      final ayah = AyahEntity(
        id: map['id'] as int,
        surahNumber: map['surahNumber'] as int,
        text: map['text'] as String,
        translation: map['translation'] as String?,
        tafsir: map['tafsir'] as String?,
        page: map['page'] as int,
        juz: map['juz'] as int,
        isSajda: map['isSajda'] as bool? ?? false,
      );
      final createdAt = DateTime.tryParse(map['createdAt'] as String? ?? '') ?? DateTime.now();
      return BookmarkEntity(id: id, ayah: ayah, createdAt: createdAt);
    } catch (_) {
      return null;
    }
  }
}
