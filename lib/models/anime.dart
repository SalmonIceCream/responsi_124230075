class Anime {
  final String id;
  final String title;
  final String posterImage;
  final String coverImage;
  final int episodeCount;
  final String ageRating;
  final double averageRating;
  final String synopsis;
  final int index;
  final Map<String, dynamic> raw;

  Anime({
    required this.id,
    required this.title,
    required this.posterImage,
    required this.coverImage,
    required this.episodeCount,
    required this.ageRating,
    required this.averageRating,
    required this.synopsis,
    required this.index,
    required this.raw,
  });

  factory Anime.fromJson(Map<String, dynamic> json) => Anime(
    id: json['id'] ?? '-',
    title: json['title'] ?? '-',
    posterImage: json['posterImage'] ?? '',
    coverImage: json['coverImage'] ?? '',
    episodeCount: json['episodeCount'] ?? 0,
    ageRating: json['ageRating'] ?? 0,
    averageRating: json['averageRating'] ?? 0,
    synopsis: json['synopsis'] ?? '_',
    index: json['index'] ?? 0,
    raw: json,
  );
}
