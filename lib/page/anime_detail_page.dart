import 'package:flutter/material.dart';
import '../models/anime.dart';
import '../repositories/anime_repository.dart';

class AnimeDetailPage extends StatefulWidget {
  final int animeIndex;
  final Anime? initialAnime;

  const AnimeDetailPage({
    super.key,
    required this.animeIndex,
    this.initialAnime,
  });

  @override
  State<AnimeDetailPage> createState() => _AnimeDetailPageState();
}

class _AnimeDetailPageState extends State<AnimeDetailPage> {
  late Future<Anime> _future;

  @override
  void initState() {
    super.initState();
    _future = AnimeRepository().getAnimeDetail(widget.animeIndex);
  }

  String _formatValue(dynamic value) {
    if (value == null || value == '') return '-';
    if (value is List) return value.isEmpty ? '-' : value.join(', ');
    return value.toString();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.initialAnime?.title ?? 'Anime Detail'),
      ),
      body: FutureBuilder<Anime>(
        future: _future,
        builder: (context, snapshot) {
          if (snapshot.connectionState != ConnectionState.done) {
            return const Center(child: CircularProgressIndicator());
          }
          if (snapshot.hasError) {
            return Center(child: Text('Error: ${snapshot.error}'));
          }
          final anime = snapshot.data!;
          return SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Center(
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(12),
                    child: Image.network(
                      anime.coverImage,
                      height: 280,
                      fit: BoxFit.cover,
                      errorBuilder: (_, __, ___) => const SizedBox(
                        height: 280,
                        child: Icon(Icons.star, size: 100),
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                Text(
                  anime.title,
                  textAlign: TextAlign.center,
                  style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                ),
                if (anime.title != anime.title) ...[
                  const SizedBox(height: 4),
                  Text(
                    'Original: ${anime.title}',
                    style: TextStyle(
                      fontSize: 14,
                      fontStyle: FontStyle.italic,
                      color: Colors.grey[700],
                    ),
                  ),
                ],
                const SizedBox(height: 16),
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(12),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Divider(),
                        ...anime.raw.entries.map(
                              (e) => ListTile(
                            dense: true,
                            title: Text(
                              e.key,
                              style: const TextStyle(fontWeight: FontWeight.bold),
                            ),
                            subtitle: Text(_formatValue(e.value)),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
