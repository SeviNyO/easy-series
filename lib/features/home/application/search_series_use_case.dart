import 'package:easy_shop/features/home/domain/serie.dart';
import 'package:easy_shop/features/home/domain/serie_repository.dart';

class SearchSeriesUseCase {
  final SerieRepository repository;

  const new({required this.repository});

  Future<List<Serie>> execute(String query) async {
    return await repository.searchSeries(query);
  }
}
