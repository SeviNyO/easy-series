import 'package:easy_shop/core/app_database.dart';
import 'package:easy_shop/features/favorites/infrastructure/local/favorite_serie_entity.dart';
import 'package:sqflite/sqflite.dart';

class FavoriteDao {
  final AppDatabase appDatabase;

  const new({required this.appDatabase});

  Future<List<FavoriteSerieEntity>> getFavorites() async {
    final Database database = await appDatabase.database;
    final List maps = await database.query('favorites');
    return maps.map((map) => FavoriteSerieEntity.fromMap(map)).toList();
  }

  Future<void> addFavorite(FavoriteSerieEntity entity) async {
    final Database database = await appDatabase.database;
    await database.insert(
      'favorites',
      entity.toMap(),
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  Future<void> removeFavorite(int id) async {
    final Database database = await appDatabase.database;
    await database.delete('favorites', where: 'id = ?', whereArgs: [id]);
  }
}
