import 'package:aman_mobile/src/core/di/dependency_injection.dart';
import 'package:aman_mobile/src/features/store/data/data_sources/remote/cart/cart_remote_data_source.dart';
import 'package:aman_mobile/src/features/store/data/data_sources/remote/cart/cart_remote_data_source_impl.dart';
import 'package:aman_mobile/src/features/store/data/data_sources/remote/order/order_remote_data_source.dart';
import 'package:aman_mobile/src/features/store/data/data_sources/remote/order/order_remote_data_source_impl.dart';
import 'package:aman_mobile/src/features/store/data/data_sources/remote/product/product_remote_data_source.dart';
import 'package:aman_mobile/src/features/store/data/data_sources/remote/product/product_remote_data_source_impl.dart';
import 'package:aman_mobile/src/features/store/data/repositories/order_repository_impl.dart';
import 'package:aman_mobile/src/features/store/data/repositories/product_repository_impl.dart';
import 'package:aman_mobile/src/features/store/domain/repositories/order_repository.dart';
import 'package:aman_mobile/src/features/store/domain/repositories/product_repository.dart';
import 'package:aman_mobile/src/features/store/domain/usecases/add_to_cart_usecase.dart';
import 'package:aman_mobile/src/features/store/domain/usecases/cancel_order_usecase.dart';
import 'package:aman_mobile/src/features/store/domain/usecases/cart_checkout_usecase.dart';
import 'package:aman_mobile/src/features/store/domain/usecases/delete_cart_item_usecase.dart';
import 'package:aman_mobile/src/features/store/domain/usecases/fetch_all_address_usecase.dart';
import 'package:aman_mobile/src/features/store/domain/usecases/fetch_all_cart_items_usecase.dart';
import 'package:aman_mobile/src/features/store/domain/usecases/fetch_all_orders_usecase.dart';
import 'package:aman_mobile/src/features/store/domain/usecases/fetch_all_products_usecase.dart';
import 'package:aman_mobile/src/features/store/domain/usecases/fetch_order_by_id_usecase.dart';
import 'package:aman_mobile/src/features/store/domain/usecases/fetch_product_usecase.dart';
import 'package:aman_mobile/src/features/store/domain/usecases/save_an_order_usecase.dart';
import 'package:aman_mobile/src/features/store/domain/usecases/update_quantity_usecase.dart';
import 'package:aman_mobile/src/features/store/presentation/controllers/cart_controller.dart';
import 'package:aman_mobile/src/features/store/presentation/controllers/order_controller.dart';
import 'package:aman_mobile/src/features/store/presentation/controllers/product_controller.dart';
import 'package:get/get.dart';

Future<void> initStoreInjections() async {
  // Remote Data Source
  sl.registerLazySingleton<ProductRemoteDataSource>(
    () => ProductRemoteDataSourceImpl(),
  );
  sl.registerLazySingleton<CartRemoteDataSource>(
    () => CartRemoteDataSourceImpl(authLocalDataSource: sl()),
  );
  sl.registerLazySingleton<OrderRemoteDataSource>(
    () => OrderRemoteDataSourceImpl(authLocalDataSource: sl()),
  );

  // Repository
  sl.registerLazySingleton<ProductRepository>(
    () => ProductRepositoryImpl(
      productRemoteDataSource: sl(),
      cartRemoteDataSource: sl(),
    ),
  );
  sl.registerLazySingleton<OrderRepository>(
    () => OrderRepositoryImpl(
      orderRemoteDataSource: sl(),
    ),
  );

  // Usecase
  sl.registerLazySingleton(
    () => FetchAllProductsUsecase(productRepository: sl()),
  );
  sl.registerLazySingleton(
    () => FetchProductUsecase(productRepository: sl()),
  );
  sl.registerLazySingleton(
    () => AddToCartUsecase(productRepository: sl()),
  );
  sl.registerLazySingleton(
    () => FetchAllCartItemsUsecase(productRepository: sl()),
  );
  sl.registerLazySingleton(
    () => UpdateQuantityUsecase(productRepository: sl()),
  );
  sl.registerLazySingleton(
    () => FetchAllAddressUsecase(orderRepository: sl()),
  );
  sl.registerLazySingleton(
    () => SaveAnOrderUsecase(orderRepository: sl()),
  );
  sl.registerLazySingleton(
    () => CartCheckoutUsecase(productRepository: sl()),
  );
  sl.registerLazySingleton(
    () => FetchAllOrdersUsecase(orderRepository: sl()),
  );
  sl.registerLazySingleton(
    () => FetchOrderByIdUsecase(orderRepository: sl()),
  );
  sl.registerLazySingleton(
    () => CancelOrderUsecase(orderRepository: sl()),
  );
  sl.registerLazySingleton(
    () => DeleteCartItemUsecase(productRepository: sl()),
  );

  // Controller
  Get.put(
    ProductController(
      fetchAllProductsUsecase: sl(),
      fetchProductUsecase: sl(),
    ),
  );
  Get.put(
    CartController(
      addToCartUsecase: sl(),
      fetchAllCartItemsUsecase: sl(),
      updateQuantityUsecase: sl(),
      fetchAllAddressUsecase: sl(),
      cartCheckoutUsecase: sl(),
      deleteCartItemUsecase: sl(),
    ),
  );
  Get.put(
    OrderController(
      saveAnOrderUsecase: sl(),
      fetchAllOrdersUsecase: sl(),
      fetchOrderByIdUsecase: sl(),
      cancelOrderUsecase: sl(),
    ),
  );
}
