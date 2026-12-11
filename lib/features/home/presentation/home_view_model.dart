import 'package:easy_shop/features/favorites/application/get_favorites_use_case.dart';
import 'package:easy_shop/features/favorites/application/remove_favorite_use_case.dart';
import 'package:easy_shop/features/favorites/application/toggle_favorite_use_case.dart';
import 'package:easy_shop/features/home/application/get_series_use_case.dart';
import 'package:easy_shop/features/home/application/search_series_use_case.dart';
import 'package:easy_shop/features/home/domain/serie.dart';
import 'package:flutter/material.dart';

class HomeViewModel extends ChangeNotifier {
  final GetSeriesUseCase getSeries;
  final SearchSeriesUseCase searchSeries;
  final GetFavoritesUseCase getFavorites;
  final ToggleFavoriteUseCase toggleFavorite;
  final RemoveFavoriteUseCase removeFavorite;

  new({
    required this.getSeries,
    required this.searchSeries,
    required this.getFavorites,
    required this.toggleFavorite,
    required this.removeFavorite,
  }) {
    loadInitialData();
  }

  List<Serie> series = [];
  List<Serie> favorites = [];
  bool isLoading = false;
  String? errorMessage;
  String? selectedCategory;

  Future<void> loadInitialData() async {
    isLoading = true;
    errorMessage = null;
    notifyListeners();

    try {
      series = await getSeries.execute();
      favorites = await getFavorites.execute();
    } catch (e) {
      errorMessage = e.toString().replaceFirst('Exception: ', '');
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  Future<void> search(String query) async {
    selectedCategory = null;
    await _loadSeries(() => searchSeries.execute(query));
  }

  bool isFavorite(int id) {
    return favorites.any((serie) => serie.id == id);
  }

  Future<void> toggleFavoriteSerie(Serie serie) async {
    await toggleFavorite.execute(serie);
    favorites = await getFavorites.execute();
    notifyListeners();
  }

  Future<void> removeFavoriteSerie(int id) async {
    favorites = favorites.where((serie) => serie.id != id).toList();
    notifyListeners();

    await removeFavorite.execute(id);
    favorites = await getFavorites.execute();
    notifyListeners();
  }

  Future<void> _loadSeries(Future<List<Serie>> Function() action) async {
    isLoading = true;
    errorMessage = null;
    notifyListeners();

    try {
      series = await action();
    } catch (e) {
      errorMessage = e.toString().replaceFirst('Exception: ', '');
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }
}
