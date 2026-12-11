import 'package:easy_shop/features/home/domain/product.dart';

abstract class FavoriteRepository {
  Future<List<Product>> getFavorites();
  Future<void> addFavorite(Product product);
  Future<void> removeFavorite(int id);
}
