class Serie {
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
}

/*
- Identificador.
- Imagen.
- Nombre.
- Géneros.
- Fecha de estreno.
- Estado.
- Duración promedio.
- Descripción.
- Idioma.
*/