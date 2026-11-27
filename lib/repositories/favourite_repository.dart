import 'dart:convert';
import 'package:hive_flutter/hive_flutter.dart';
import '../models/anime.dart';

class FavoriteRepository {
  static const _boxName = 'favorites';

  static Future<void> init() async {
    await Hive.openBox<String>(_boxName);
  }

  Box<String> get _box => Hive.box<String>(_boxName);

  List<Anime> getAll() =>
      _box.values.map((e) => Anime.fromJson(jsonDecode(e))).toList();

  bool isFavorite(String title) => title.isNotEmpty && _box.containsKey(title);

  Future<void> add(Anime anime) async {
    if (anime.title.isNotEmpty) {
      await _box.put(anime.title, jsonEncode(anime.toJson()));
    }
  }

  Future<void> remove(String title) async {
    if (title.isNotEmpty) {
      await _box.delete(title);
    }
  }
}

extension on Anime {
  Object? toJson() {}
}