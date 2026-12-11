import 'package:easy_shop/features/home/domain/category.dart';
import 'package:easy_shop/features/home/domain/product.dart';

abstract class ProductRepository {
  Future<List<Product>> getProducts();
  Future<List<Product>> searchProducts(String query);
  Future<List<Product>> getProductsByCategory(String category);
  Future<List<Category>> getCategories();
}
