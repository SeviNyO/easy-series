import 'package:easy_shop/core/app_database.dart';
import 'package:easy_shop/features/favorites/application/get_favorites_use_case.dart';
import 'package:easy_shop/features/favorites/application/remove_favorite_use_case.dart';
import 'package:easy_shop/features/favorites/application/toggle_favorite_use_case.dart';
import 'package:easy_shop/features/favorites/domain/favorite_repository.dart';
import 'package:easy_shop/features/favorites/infrastructure/favorite_repository_impl.dart';
import 'package:easy_shop/features/favorites/infrastructure/local/favorite_dao.dart';
import 'package:easy_shop/features/home/application/get_series_use_case.dart';
import 'package:easy_shop/features/home/application/search_series_use_case.dart';
import 'package:easy_shop/features/home/domain/serie_repository.dart';
import 'package:easy_shop/features/home/infrastructure/serie_repository_impl.dart';
import 'package:easy_shop/features/home/infrastructure/remote/serie_api.dart';
import 'package:easy_shop/features/home/presentation/home_view_model.dart';
import 'package:get_it/get_it.dart';

final getIt = GetIt.instance;

void setupDependencies() {
  getIt.registerLazySingleton<AppDatabase>(() => AppDatabase());
  getIt.registerLazySingleton<FavoriteDao>(
    () => FavoriteDao(appDatabase: getIt<AppDatabase>()),
  );
  getIt.registerLazySingleton<FavoriteRepository>(
    () => FavoriteRepositoryImpl(dao: getIt<FavoriteDao>()),
  );
  getIt.registerLazySingleton<GetFavoritesUseCase>(
    () => GetFavoritesUseCase(repository: getIt<FavoriteRepository>()),
  );
  getIt.registerLazySingleton<ToggleFavoriteUseCase>(
    () => ToggleFavoriteUseCase(repository: getIt<FavoriteRepository>()),
  );
  getIt.registerLazySingleton<RemoveFavoriteUseCase>(
    () => RemoveFavoriteUseCase(repository: getIt<FavoriteRepository>()),
  );

  getIt.registerLazySingleton<SerieApi>(() => SerieApi());
  getIt.registerLazySingleton<SerieRepository>(
    () => SerieRepositoryImpl(api: getIt<SerieApi>()),
  );
  getIt.registerLazySingleton<GetSeriesUseCase>(
    () => GetSeriesUseCase(repository: getIt<SerieRepository>()),
  );
  getIt.registerLazySingleton<SearchSeriesUseCase>(
    () => SearchSeriesUseCase(repository: getIt<SerieRepository>()),
  );
  getIt.registerLazySingleton<HomeViewModel>(
    () => HomeViewModel(
      getSeries: getIt<GetSeriesUseCase>(),
      searchSeries: getIt<SearchSeriesUseCase>(),
      getFavorites: getIt<GetFavoritesUseCase>(),
      toggleFavorite: getIt<ToggleFavoriteUseCase>(),
      removeFavorite: getIt<RemoveFavoriteUseCase>(),
    ),
  );
}
