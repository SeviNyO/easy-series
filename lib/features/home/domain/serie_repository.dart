import 'package:easy_shop/features/home/domain/serie.dart';

abstract class SerieRepository {
  Future<List<Serie>> getSeries();
  Future<List<Serie>> searchSeries(String query);
}
