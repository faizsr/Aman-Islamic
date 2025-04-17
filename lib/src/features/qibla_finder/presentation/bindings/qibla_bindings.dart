import 'package:aman_mobile/src/core/di/dependency_injection.dart';
import 'package:aman_mobile/src/features/qibla_finder/presentation/controllers/qibla_controller.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/get_instance.dart';

class QiblaBindings extends Bindings {
  @override
  void dependencies() {
    Get.put(QiblaController(
      getQiblaDirectionUsecase: sl(),
      getLocationUsecase: sl(),
    ));
  }
}
