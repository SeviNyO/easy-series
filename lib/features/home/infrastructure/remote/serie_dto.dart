class SerieDto {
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

  factory SerieDto.fromJson(Map<String, dynamic> json) {
    return SerieDto(
      id: json['id'],
      image:
          (json['image'] as Map<String, dynamic>?)?['medium'] as String? ?? '',
      name: json['name'],
      genres: List<String>.from((json['genres'] as List?) ?? []),
      premiered: json['premiered'] as String? ?? '',
      status: json['status'] as String? ?? '',
      averageRuntime: json['averageRuntime'].toString(),
      summary: json['summary'] as String? ?? '',
      language: json['language'] as String? ?? '',
      rating:
          ((json['rating'] as Map<String, dynamic>?)?['average'] as num?)
              ?.toDouble() ??
          0.0,
    );
  }
}
