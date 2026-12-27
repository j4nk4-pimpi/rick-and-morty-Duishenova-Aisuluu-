import 'package:flutter/material.dart';
import '../../domain/entities/character.dart';
import '../../domain/repositories/character_repository.dart';

class DetailsScreen extends StatefulWidget {
  const DetailsScreen({super.key, required this.character, required this.repository});
  final Character character;
  final CharacterRepository repository;

  @override
  State<DetailsScreen> createState() => _DetailsScreenState();
}

class _DetailsScreenState extends State<DetailsScreen> {
  bool _favorite = false;

  @override
  void initState() {
    super.initState();
    _loadFavorite();
  }

  Future<void> _loadFavorite() async {
    final value = await widget.repository.isFavorite(widget.character.id);
    if (mounted) setState(() => _favorite = value);
  }

  Future<void> _toggleFavorite() async {
    await widget.repository.toggleFavorite(widget.character);
    if (mounted) setState(() => _favorite = !_favorite);
  }

  @override
  Widget build(BuildContext context) {
    final c = widget.character;
    final alive = c.status.toLowerCase() == 'alive';
    return Scaffold(
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: 390,
            pinned: true,
            backgroundColor: const Color(0xFF10151B),
            actions: [
              IconButton(
                onPressed: _toggleFavorite,
                icon: Icon(_favorite ? Icons.favorite : Icons.favorite_border,
                    color: _favorite ? const Color(0xFFFF6685) : Colors.white),
              ),
              const SizedBox(width: 8),
            ],
            flexibleSpace: FlexibleSpaceBar(
              background: Stack(
                fit: StackFit.expand,
                children: [
                  Image.network(c.image, fit: BoxFit.cover,
                      errorBuilder: (_, __, ___) => const ColoredBox(color: Color(0xFF26313B))),
                  const DecoratedBox(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [Colors.transparent, Color(0xFF10151B)],
                        stops: [0.45, 1],
                      ),
                    ),
                  ),
                  Positioned(
                    left: 22,
                    right: 22,
                    bottom: 22,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(c.name, style: const TextStyle(fontSize: 30, fontWeight: FontWeight.w900)),
                        const SizedBox(height: 7),
                        Row(children: [
                          Container(width: 8, height: 8,
                              decoration: BoxDecoration(color: alive ? const Color(0xFFB7E34A) : Colors.orangeAccent, shape: BoxShape.circle)),
                          const SizedBox(width: 7),
                          Text(c.status, style: const TextStyle(fontWeight: FontWeight.w600)),
                        ]),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(20, 14, 20, 32),
            sliver: SliverList.list(children: [
              const Text('ИНФОРМАЦИЯ', style: TextStyle(color: Color(0xFFB7E34A), letterSpacing: 2, fontSize: 11, fontWeight: FontWeight.bold)),
              const SizedBox(height: 14),
              _InfoTile(label: 'Вид', value: c.species, icon: Icons.biotech_outlined),
              _InfoTile(label: 'Тип', value: c.type.isEmpty ? 'Не указан' : c.type, icon: Icons.category_outlined),
              _InfoTile(label: 'Пол', value: c.gender, icon: Icons.person_outline),
              _InfoTile(label: 'Происхождение', value: c.origin, icon: Icons.public),
              _InfoTile(label: 'Местоположение', value: c.location, icon: Icons.location_on_outlined),
              const SizedBox(height: 12),
              OutlinedButton.icon(
                onPressed: _toggleFavorite,
                icon: Icon(_favorite ? Icons.favorite : Icons.favorite_border),
                label: Text(_favorite ? 'Убрать из избранного' : 'Добавить в избранное'),
              ),
            ]),
          ),
        ],
      ),
    );
  }
}

class _InfoTile extends StatelessWidget {
  const _InfoTile({required this.label, required this.value, required this.icon});
  final String label;
  final String value;
  final IconData icon;

  @override
  Widget build(BuildContext context) => Container(
    margin: const EdgeInsets.only(bottom: 10),
    padding: const EdgeInsets.all(15),
    decoration: BoxDecoration(
      color: const Color(0xFF1A222B),
      borderRadius: BorderRadius.circular(15),
    ),
    child: Row(children: [
      Icon(icon, color: const Color(0xFFB7E34A)),
      const SizedBox(width: 13),
      Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text(label, style: TextStyle(color: Colors.white.withValues(alpha: .55), fontSize: 12)),
        const SizedBox(height: 3),
        Text(value, style: const TextStyle(fontWeight: FontWeight.w600)),
      ])),
    ]),
  );
}
