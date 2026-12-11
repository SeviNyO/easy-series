import 'package:easy_shop/features/home/domain/serie.dart';
import 'package:easy_shop/features/home/domain/serie_repository.dart';
import 'package:easy_shop/features/home/infrastructure/remote/serie_api.dart';
import 'package:easy_shop/features/home/infrastructure/remote/serie_dto.dart';

class SerieRepositoryImpl implements SerieRepository {
  final SerieApi api;

  const new({required this.api});

  @override
  Future<List<Serie>> getSeries() async {
    final List<SerieDto> dtos = await api.getSeries();
    return dtos.map(_toSerie).toList();
  }

  @override
  Future<List<Serie>> searchSeries(String query) async {
    if (query.trim().isEmpty) {
      return getSeries();
    }

    final List<SerieDto> dtos = await api.searchSeries(query.trim());
    return dtos.map(_toSerie).toList();
  }

  Serie _toSerie(SerieDto dto) {
    return Serie(
      id: dto.id,
      name: dto.name,
      image: dto.image,
      genres: dto.genres,
      premiered: dto.premiered,
      status: dto.status,
      averageRuntime: dto.averageRuntime,
      summary: dto.summary,
      language: dto.language,
      rating: dto.rating,
    );
  }
}
