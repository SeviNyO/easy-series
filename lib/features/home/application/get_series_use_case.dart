import 'package:easy_shop/features/home/domain/serie.dart';
import 'package:easy_shop/features/home/domain/serie_repository.dart';

class GetSeriesUseCase {
  final SerieRepository repository;

  const new({required this.repository});

  Future<List<Serie>> execute() async {
    return await repository.getSeries();
  }
}
