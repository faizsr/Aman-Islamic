import 'package:aman_mobile/src/core/di/dependency_injection.dart';
import 'package:aman_mobile/src/features/store/data/data_sources/remote/product/product_remote_data_source.dart';
import 'package:aman_mobile/src/features/store/data/data_sources/remote/product/product_remote_data_source_impl.dart';
import 'package:aman_mobile/src/features/store/data/repositories/product_repository_impl.dart';
import 'package:aman_mobile/src/features/store/domain/repositories/product_repository.dart';
import 'package:aman_mobile/src/features/store/domain/usecases/fetch_all_products_usecase.dart';
import 'package:aman_mobile/src/features/store/domain/usecases/fetch_product_usecase.dart';
import 'package:aman_mobile/src/features/store/presentation/controllers/product_controller.dart';
import 'package:get/get.dart';

Future<void> initStoreInjections() async {
  // Remote Data Source
  sl.registerLazySingleton<ProductRemoteDataSource>(
    () => ProductRemoteDataSourceImpl(),
  );

  // Repository
  sl.registerLazySingleton<ProductRepository>(
    () => ProductRepositoryImpl(productRemoteDataSource: sl()),
  );

  // Usecase
  sl.registerLazySingleton(
    () => FetchAllProductsUsecase(productRepository: sl()),
  );
  sl.registerLazySingleton(
    () => FetchProductUsecase(productRepository: sl()),
  );

  // Controller
  Get.put(
    ProductController(
      fetchAllProductsUsecase: sl(),
      fetchProductUsecase: sl(),
    ),
  );
}
