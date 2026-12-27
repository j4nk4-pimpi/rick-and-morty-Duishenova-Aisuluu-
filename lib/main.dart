import 'package:flutter/material.dart';
import 'data/datasources/character_api.dart';
import 'data/datasources/favorites_storage.dart';
import 'data/repositories/character_repository_impl.dart';
import 'domain/repositories/character_repository.dart';
import 'presentation/screens/main_screen.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  final CharacterRepository repository = CharacterRepositoryImpl(
    api: CharacterApi(),
    storage: FavoritesStorage(),
  );
  runApp(RickAndMortyApp(repository: repository));
}

class RickAndMortyApp extends StatelessWidget {
  const RickAndMortyApp({super.key, required this.repository});

  final CharacterRepository repository;

  @override
  Widget build(BuildContext context) {
    const background = Color(0xFF10151B);
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Rick & Morty',
      theme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: background,
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFFB7E34A),
          brightness: Brightness.dark,
          surface: const Color(0xFF1A222B),
        ),
        useMaterial3: true,
        appBarTheme: const AppBarTheme(
          backgroundColor: background,
          foregroundColor: Colors.white,
          centerTitle: false,
        ),
        cardTheme: CardThemeData(
          color: const Color(0xFF1A222B),
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(18),
          ),
        ),
      ),
      home: MainScreen(repository: repository),
    );
  }
}
