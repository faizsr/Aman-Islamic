import 'package:aman_mobile/src/core/di/dependency_injection.dart';
import 'package:aman_mobile/src/features/store/presentation/controllers/product_controller.dart';
import 'package:get/instance_manager.dart';

class ProductBindings extends Bindings {
  @override
  void dependencies() {
    Get.put(
      ProductController(
        fetchAllProductsUsecase: sl(),
        fetchProductUsecase: sl(),
        fetchAllCategoriesUsecase: sl(),
      ),
    );
  }
}
