import 'package:easy_shop/features/home/domain/serie.dart';

abstract class FavoriteRepository {
  Future<List<Serie>> getFavorites();
  Future<void> addFavorite(Serie serie);
  Future<void> removeFavorite(int id);
}
