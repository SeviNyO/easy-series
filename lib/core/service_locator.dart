import 'package:easy_shop/features/auth/application/login_use_case.dart';
import 'package:easy_shop/features/auth/domain/auth_repository.dart';
import 'package:easy_shop/features/auth/infrastructure/auth_repository_impl.dart';
import 'package:easy_shop/features/auth/infrastructure/remote/auth_api.dart';
import 'package:easy_shop/features/auth/presentation/login_view_model.dart';
import 'package:easy_shop/features/home/application/get_categories_use_case.dart';
import 'package:easy_shop/features/home/application/get_products_by_category_use_case.dart';
import 'package:easy_shop/features/home/application/get_products_use_case.dart';
import 'package:easy_shop/features/home/application/search_products_use_case.dart';
import 'package:easy_shop/features/home/domain/product_repository.dart';
import 'package:easy_shop/features/home/infrastructure/product_repository_impl.dart';
import 'package:easy_shop/features/home/infrastructure/remote/product_api.dart';
import 'package:easy_shop/features/home/presentation/home_view_model.dart';
import 'package:get_it/get_it.dart';

final getIt = GetIt.instance;

void setupDependencies() {
  getIt.registerLazySingleton<ProductApi>(() => ProductApi());
  getIt.registerLazySingleton<ProductRepository>(
    () => ProductRepositoryImpl(api: getIt<ProductApi>()),
  );
  getIt.registerLazySingleton<GetProductsUseCase>(
    () => GetProductsUseCase(repository: getIt<ProductRepository>()),
  );
  getIt.registerLazySingleton<SearchProductsUseCase>(
    () => SearchProductsUseCase(repository: getIt<ProductRepository>()),
  );
  getIt.registerLazySingleton<GetProductsByCategoryUseCase>(
    () => GetProductsByCategoryUseCase(repository: getIt<ProductRepository>()),
  );
  getIt.registerLazySingleton<GetCategoriesUseCase>(
    () => GetCategoriesUseCase(repository: getIt<ProductRepository>()),
  );
  getIt.registerLazySingleton<HomeViewModel>(
    () => HomeViewModel(
      getProducts: getIt<GetProductsUseCase>(),
      searchProducts: getIt<SearchProductsUseCase>(),
      getProductsByCategory: getIt<GetProductsByCategoryUseCase>(),
      getCategories: getIt<GetCategoriesUseCase>(),
    ),
  );

  getIt.registerLazySingleton<AuthApi>(() => AuthApi());
  getIt.registerLazySingleton<AuthRepository>(
    () => AuthRepositoryImpl(api: getIt<AuthApi>()),
  );
  getIt.registerLazySingleton<LoginUseCase>(
    () => LoginUseCase(repository: getIt<AuthRepository>()),
  );
  getIt.registerLazySingleton<LoginViewModel>(
    () => LoginViewModel(login: getIt<LoginUseCase>()),
  );
}
