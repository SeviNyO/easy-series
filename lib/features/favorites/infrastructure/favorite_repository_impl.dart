import 'package:easy_shop/features/favorites/domain/favorite_repository.dart';
import 'package:easy_shop/features/favorites/infrastructure/local/favorite_dao.dart';
import 'package:easy_shop/features/favorites/infrastructure/local/favorite_serie_entity.dart';
import 'package:easy_shop/features/home/domain/serie.dart';

class FavoriteRepositoryImpl implements FavoriteRepository {
  final FavoriteDao dao;

  const new({required this.dao});

  @override
  Future<List<Serie>> getFavorites() async {
    final List<FavoriteSerieEntity> entities = await dao.getFavorites();
    return entities
        .map(
          (entity) => Serie(
            id: entity.id,
            image: entity.image,
            name: entity.name,
            genres: entity.genres,
            premiered: entity.premiered,
            status: entity.status,
            averageRuntime: entity.averageRuntime,
            summary: entity.summary,
            language: entity.language,
            rating: entity.rating,
          ),
        )
        .toList();
  }

  @override
  Future<void> addFavorite(Serie serie) async {
    await dao.addFavorite(
      FavoriteSerieEntity(
        id: serie.id,
        image: serie.image,
        name: serie.name,
        genres: serie.genres,
        premiered: serie.premiered,
        status: serie.status,
        averageRuntime: serie.averageRuntime,
        summary: serie.summary,
        language: serie.language,
        rating: serie.rating,
      ),
    );
  }

  @override
  Future<void> removeFavorite(int id) async {
    await dao.removeFavorite(id);
  }
}
