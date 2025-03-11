import 'package:aman_mobile/src/core/di/dependency_injection.dart';
import 'package:aman_mobile/src/features/home/presentation/controllers/tasbih_controller.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/get_instance.dart';

class TasbihBindings extends Bindings {
  @override
  void dependencies() {
    Get.put(TasbihController(addToCalendarUsecase: sl()));
  }
}
