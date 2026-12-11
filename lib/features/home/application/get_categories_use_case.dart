import 'package:easy_shop/features/home/domain/category.dart';
import 'package:easy_shop/features/home/domain/product_repository.dart';

class GetCategoriesUseCase {
  final ProductRepository repository;

  const new({required this.repository});

  Future<List<Category>> execute() async {
    return await repository.getCategories();
  }
}
