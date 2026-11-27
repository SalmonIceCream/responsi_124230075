import '../models/anime.dart';
import '../services/api_client.dart';

class AnimeRepository {
  final _api = ApiClient();

  Future<List<Anime>> getAnime() async {
    final data = await _api.getList('anime');
    return data.map(Anime.fromJson).toList();
  }

  Future<Anime> getAnimeDetail(int index) async {
    final data = await _api.getMap('anime?index=$index');
    return Anime.fromJson(data);
  }
}
