import 'package:easy_shop/features/home/application/get_categories_use_case.dart';
import 'package:easy_shop/features/home/application/get_products_by_category_use_case.dart';
import 'package:easy_shop/features/home/application/get_products_use_case.dart';
import 'package:easy_shop/features/home/application/search_products_use_case.dart';
import 'package:easy_shop/features/home/domain/category.dart';
import 'package:easy_shop/features/home/domain/product.dart';
import 'package:flutter/material.dart';

class HomeViewModel extends ChangeNotifier {
  final GetProductsUseCase getProducts;
  final SearchProductsUseCase searchProducts;
  final GetProductsByCategoryUseCase getProductsByCategory;
  final GetCategoriesUseCase getCategories;

  new({
    required this.getProducts,
    required this.searchProducts,
    required this.getProductsByCategory,
    required this.getCategories,
  }) {
    loadInitialData();
  }

  List<Product> products = [];
  List<Category> categories = [];
  bool isLoading = false;
  String? errorMessage;
  String? selectedCategory;

  Future<void> loadInitialData() async {
    isLoading = true;
    errorMessage = null;
    notifyListeners();

    try {
      products = await getProducts.execute();
      categories = await getCategories.execute();
    } catch (e) {
      errorMessage = e.toString();
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  Future<void> search(String query) async {
    selectedCategory = null;
    await _loadProducts(() => searchProducts.execute(query));
  }

  Future<void> filterByCategory(String? category) async {
    selectedCategory = category;

    if (category == null) {
      await _loadProducts(getProducts.execute);
      return;
    }

    await _loadProducts(() => getProductsByCategory.execute(category));
  }

  Future<void> _loadProducts(Future<List<Product>> Function() action) async {
    isLoading = true;
    errorMessage = null;
    notifyListeners();

    try {
      products = await action();
    } catch (e) {
      errorMessage = e.toString();
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }
}
