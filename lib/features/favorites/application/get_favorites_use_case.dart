import 'package:easy_shop/features/favorites/domain/favorite_repository.dart';
import 'package:easy_shop/features/home/domain/product.dart';

class GetFavoritesUseCase {
  final FavoriteRepository repository;

  const new({required this.repository});

  Future<List<Product>> execute() {
    return repository.getFavorites();
  }
}
