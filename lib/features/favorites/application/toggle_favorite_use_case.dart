import 'package:easy_shop/features/favorites/domain/favorite_repository.dart';
import 'package:easy_shop/features/home/domain/product.dart';

class ToggleFavoriteUseCase {
  final FavoriteRepository repository;

  const new({required this.repository});

  Future<void> execute(Product product) async {
    final List<Product> favorites = await repository.getFavorites();

    favorites.any((item) => item.id == product.id)
        ? await repository.removeFavorite(product.id)
        : await repository.addFavorite(product);
  }
}
