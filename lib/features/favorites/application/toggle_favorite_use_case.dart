import 'package:easy_shop/features/favorites/domain/favorite_repository.dart';
import 'package:easy_shop/features/home/domain/serie.dart';

class ToggleFavoriteUseCase {
  final FavoriteRepository repository;

  const new({required this.repository});

  Future<void> execute(Serie serie) async {
    final List<Serie> favorites = await repository.getFavorites();

    favorites.any((item) => item.id == serie.id)
        ? await repository.removeFavorite(serie.id)
        : await repository.addFavorite(serie);
  }
}
