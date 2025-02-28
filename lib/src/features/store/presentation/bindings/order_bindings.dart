import 'package:aman_mobile/src/core/di/dependency_injection.dart';
import 'package:aman_mobile/src/features/store/presentation/controllers/order_controller.dart';
import 'package:get/instance_manager.dart';

class OrderBindings extends Bindings {
  @override
  void dependencies() {
    Get.put(
      OrderController(
        saveAnOrderUsecase: sl(),
        fetchAllOrdersUsecase: sl(),
        fetchOrderByIdUsecase: sl(),
        cancelOrderUsecase: sl(),
        addAddressUsecase: sl(),
      ),
    );
  }
}
