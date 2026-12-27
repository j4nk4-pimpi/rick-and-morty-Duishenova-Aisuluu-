import '../entities/character.dart';

abstract class CharacterRepository {
  Future<List<Character>> getCharacters();
  Future<List<Character>> getFavorites();
  Future<bool> isFavorite(int characterId);
  Future<void> toggleFavorite(Character character);
}
