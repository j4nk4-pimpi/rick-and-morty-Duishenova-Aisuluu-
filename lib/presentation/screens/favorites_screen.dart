import 'package:flutter/material.dart';
import '../../domain/entities/character.dart';
import '../../domain/repositories/character_repository.dart';
import '../widgets/character_card.dart';
import 'details_screen.dart';

class FavoritesScreen extends StatefulWidget {
  const FavoritesScreen({super.key, required this.repository});
  final CharacterRepository repository;

  @override
  State<FavoritesScreen> createState() => _FavoritesScreenState();
}

class _FavoritesScreenState extends State<FavoritesScreen> {
  late Future<List<Character>> _favoritesFuture;

  @override
  void initState() {
    super.initState();
    _load();
  }

  void _load() {
    _favoritesFuture = widget.repository.getFavorites();
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<List<Character>>(
      future: _favoritesFuture,
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(child: CircularProgressIndicator(color: Color(0xFFB7E34A)));
        }
        if (snapshot.hasError) {
          return const Center(child: Text('Не удалось загрузить избранное'));
        }
        final favorites = snapshot.data ?? [];
        return CustomScrollView(
          slivers: [
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(20, 22, 20, 18),
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  const Text('ТВОЯ КОЛЛЕКЦИЯ', style: TextStyle(color: Color(0xFFB7E34A), letterSpacing: 2, fontSize: 11, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 8),
                  const Text('Избранное', style: TextStyle(fontSize: 30, fontWeight: FontWeight.w800)),
                  const SizedBox(height: 5),
                  Text('Любимые герои мультивселенной', style: TextStyle(color: Colors.white.withValues(alpha: .6))),
                ]),
              ),
            ),
            if (favorites.isEmpty)
              const SliverFillRemaining(
                child: Center(
                  child: Padding(
                    padding: EdgeInsets.all(30),
                    child: Column(mainAxisSize: MainAxisSize.min, children: [
                      Icon(Icons.favorite_border, size: 52, color: Color(0xFFB7E34A)),
                      SizedBox(height: 14),
                      Text('Пока здесь пусто', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                      SizedBox(height: 6),
                      Text('Добавляй персонажей в избранное, нажимая на сердечко.', textAlign: TextAlign.center),
                    ]),
                  ),
                ),
              )
            else
              SliverPadding(
                padding: const EdgeInsets.fromLTRB(16, 0, 16, 24),
                sliver: SliverGrid(
                  delegate: SliverChildBuilderDelegate(
                    (context, index) {
                      final character = favorites[index];
                      return CharacterCard(
                        character: character,
                        repository: widget.repository,
                        onFavoriteChanged: () => setState(() => _load()),
                        onTap: () => Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => DetailsScreen(character: character, repository: widget.repository),
                          ),
                        ).then((_) => setState(() => _load())),
                      );
                    },
                    childCount: favorites.length,
                  ),
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    crossAxisSpacing: 12,
                    mainAxisSpacing: 12,
                    childAspectRatio: .69,
                  ),
                ),
              ),
          ],
        );
      },
    );
  }
}
