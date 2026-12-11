import 'dart:convert';

class FavoriteSerieEntity {
  final int id;
  final String image;
  final String name;
  final List<String> genres;
  final String premiered;
  final String status;
  final String averageRuntime;
  final String summary;
  final String language;
  final Object rating;

  const new({
    required this.id,
    required this.image,
    required this.name,
    required this.genres,
    required this.premiered,
    required this.status,
    required this.averageRuntime,
    required this.summary,
    required this.language,
    required this.rating,
  });

  factory FavoriteSerieEntity.fromMap(Map<String, dynamic> map) {
    return FavoriteSerieEntity(
      id: map['id'],
      image: map['image'] as String? ?? '',
      name: map['name'] as String? ?? '',
      genres: List<String>.from(
        jsonDecode((map['genres'] as String?) ?? '[]') as List,
      ),
      premiered: map['premiered'] as String? ?? '',
      status: map['status'] as String? ?? '',
      averageRuntime: map['averageRuntime'].toString(),
      summary: map['summary'] as String? ?? '',
      language: map['language'] as String? ?? '',
      rating: map['rating'] ?? 0.0,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'image': image,
      'name': name,
      'genres': jsonEncode(genres),
      'premiered': premiered,
      'status': status,
      'averageRuntime': averageRuntime,
      'summary': summary,
      'language': language,
      'rating': rating,
    };
  }
}
