import 'package:aman_mobile/src/core/di/dependency_injection.dart';
import 'package:aman_mobile/src/features/home/presentation/controllers/location_controller.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/get_instance.dart';

class LocationBindings extends Bindings {
  @override
  void dependencies() {
    Get.put(
      LocationController(
        searchLocationUsecase: sl(),
        getLocationUsecase: sl(),
        getTimezoneUsecase: sl(),
      ),
    );
  }
}
