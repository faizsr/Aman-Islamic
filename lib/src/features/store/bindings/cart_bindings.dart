import 'package:aman_mobile/src/core/di/dependency_injection.dart';
import 'package:aman_mobile/src/features/store/presentation/controllers/cart_controller.dart';
import 'package:get/instance_manager.dart';

class CartBindings extends Bindings {
  @override
  void dependencies() {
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
  }
}
