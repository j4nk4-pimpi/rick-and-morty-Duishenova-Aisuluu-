import 'package:flutter/material.dart';
import '../../domain/repositories/character_repository.dart';
import 'characters_screen.dart';
import 'favorites_screen.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key, required this.repository});
  final CharacterRepository repository;

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _selectedIndex = 0;
  int _favoritesVersion = 0;

  @override
  Widget build(BuildContext context) {
    final pages = [
      CharactersScreen(repository: widget.repository),
      FavoritesScreen(key: ValueKey('favorites-$_favoritesVersion'), repository: widget.repository),
    ];

    return Scaffold(
      body: SafeArea(
        child: IndexedStack(index: _selectedIndex, children: pages),
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _selectedIndex,
        onDestinationSelected: (index) => setState(() {
          _selectedIndex = index;
          if (index == 1) _favoritesVersion++;
        }),
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.travel_explore_outlined),
            selectedIcon: Icon(Icons.travel_explore),
            label: 'Персонажи',
          ),
          NavigationDestination(
            icon: Icon(Icons.favorite_border),
            selectedIcon: Icon(Icons.favorite),
            label: 'Избранное',
          ),
        ],
      ),
    );
  }
}
