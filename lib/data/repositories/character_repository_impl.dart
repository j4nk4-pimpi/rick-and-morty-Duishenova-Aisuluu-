import '../../domain/entities/character.dart';
import '../../domain/repositories/character_repository.dart';
import '../datasources/character_api.dart';
import '../datasources/favorites_storage.dart';

class CharacterRepositoryImpl implements CharacterRepository {
  CharacterRepositoryImpl({required this.api, required this.storage});

  final CharacterApi api;
  final FavoritesStorage storage;

  @override
  Future<List<Character>> getCharacters() => api.fetchCharacters();

  @override
  Future<List<Character>> getFavorites() => storage.loadFavorites();

  @override
  Future<bool> isFavorite(int characterId) async {
    final favorites = await storage.loadFavorites();
    return favorites.any((character) => character.id == characterId);
  }

  @override
  Future<void> toggleFavorite(Character character) async {
    final favorites = await storage.loadFavorites();
    final exists = favorites.any((item) => item.id == character.id);
    if (exists) {
      favorites.removeWhere((item) => item.id == character.id);
    } else {
      favorites.add(character);
    }
    await storage.saveFavorites(favorites);
  }
}
