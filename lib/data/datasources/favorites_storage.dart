import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../../domain/entities/character.dart';

class FavoritesStorage {
  static const _key = 'favorite_characters';

  Future<List<Character>> loadFavorites() async {
    final prefs = await SharedPreferences.getInstance();
    final saved = prefs.getString(_key);
    if (saved == null || saved.isEmpty) return [];
    try {
      final decoded = jsonDecode(saved) as List<dynamic>;
      return decoded
          .map((item) => Character.fromJson(item as Map<String, dynamic>))
          .toList();
    } catch (_) {
      return [];
    }
  }

  Future<void> saveFavorites(List<Character> characters) async {
    final prefs = await SharedPreferences.getInstance();
    final encoded = jsonEncode(characters.map((c) => c.toJson()).toList());
    await prefs.setString(_key, encoded);
  }
}
