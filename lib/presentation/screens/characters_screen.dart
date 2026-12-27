import 'package:flutter/material.dart';
import '../../domain/entities/character.dart';
import '../../domain/repositories/character_repository.dart';
import '../widgets/character_card.dart';
import 'details_screen.dart';

class CharactersScreen extends StatefulWidget {
  const CharactersScreen({super.key, required this.repository});
  final CharacterRepository repository;

  @override
  State<CharactersScreen> createState() => _CharactersScreenState();
}

class _CharactersScreenState extends State<CharactersScreen> {
  late Future<List<Character>> _charactersFuture;

  @override
  void initState() {
    super.initState();
    _charactersFuture = widget.repository.getCharacters();
  }

  void _reload() {
    setState(() => _charactersFuture = widget.repository.getCharacters());
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<List<Character>>(
      future: _charactersFuture,
      builder: (context, snapshot) {
        return CustomScrollView(
          slivers: [
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(20, 22, 20, 16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('WUBBA LUBBA DUB DUB',
                        style: TextStyle(color: Color(0xFFB7E34A), letterSpacing: 2, fontSize: 11, fontWeight: FontWeight.bold)),
                    const SizedBox(height: 8),
                    const Text('Персонажи',
                        style: TextStyle(fontSize: 30, fontWeight: FontWeight.w800)),
                    const SizedBox(height: 5),
                    Text('Исследуй бесконечную мультивселенную',
                        style: TextStyle(color: Colors.white.withValues(alpha: .6))),
                  ],
                ),
              ),
            ),
            if (snapshot.connectionState == ConnectionState.waiting)
              const SliverFillRemaining(
                child: Center(child: CircularProgressIndicator(color: Color(0xFFB7E34A))),
              )
            else if (snapshot.hasError)
              SliverFillRemaining(
                child: _MessageState(
                  icon: Icons.wifi_off,
                  title: 'Не удалось загрузить персонажей',
                  subtitle: 'Проверь подключение к интернету и попробуй ещё раз.',
                  buttonText: 'Повторить',
                  onPressed: _reload,
                ),
              )
            else
              SliverPadding(
                padding: const EdgeInsets.fromLTRB(16, 0, 16, 24),
                sliver: SliverGrid(
                  delegate: SliverChildBuilderDelegate(
                    (context, index) {
                      final character = snapshot.data![index];
                      return CharacterCard(
                        character: character,
                        repository: widget.repository,
                        onTap: () => Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => DetailsScreen(
                              character: character,
                              repository: widget.repository,
                            ),
                          ),
                        ).then((_) => setState(() {})),
                      );
                    },
                    childCount: snapshot.data!.length,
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

class _MessageState extends StatelessWidget {
  const _MessageState({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.buttonText,
    required this.onPressed,
  });

  final IconData icon;
  final String title;
  final String subtitle;
  final String buttonText;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) => Center(
    child: Padding(
      padding: const EdgeInsets.all(28),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 44, color: const Color(0xFFB7E34A)),
          const SizedBox(height: 16),
          Text(title, textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          const SizedBox(height: 8),
          Text(subtitle, textAlign: TextAlign.center,
              style: TextStyle(color: Colors.white.withValues(alpha: .6))),
          const SizedBox(height: 18),
          FilledButton(onPressed: onPressed, child: Text(buttonText)),
        ],
      ),
    ),
  );
}
