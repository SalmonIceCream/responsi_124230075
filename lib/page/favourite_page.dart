import 'package:flutter/material.dart';
import '../models/anime.dart';
import '../repositories/favourite_repository.dart';
import '../services/notification_service.dart';

class FavoriteAnimePage extends StatefulWidget {
  const FavoriteAnimePage({super.key});

  @override
  State<FavoriteAnimePage> createState() => _FavoriteAnimePageState();
}

class _FavoriteAnimePageState extends State<FavoriteAnimePage> {
  final _fav = FavoriteRepository();
  late List<Anime> _items = _fav.getAll();

  Future<void> _delete(Anime anime) async {
    await _fav.remove(anime.title);
    await NotificationService.showDeleteNotification(anime.title);
    if (!mounted) return;
    setState(() => _items = _fav.getAll());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Favourite Anime')),
      body: _items.isEmpty
          ? const Center(child: Text('Belum ada anime favorit'))
          : ListView.builder(
        padding: const EdgeInsets.all(12),
        itemCount: _items.length,
        itemBuilder: (_, i) {
          final anime = _items[i];
          return Card(
            child: ListTile(
              leading: const Icon(Icons.movie),
              title: Text(anime.title,
                  style: const TextStyle(fontWeight: FontWeight.bold)),
              trailing: IconButton(
                icon: const Icon(Icons.delete, color: Colors.red),
                onPressed: () => _delete(anime),
              ),
            ),
          );
        },
      ),
    );
  }
}