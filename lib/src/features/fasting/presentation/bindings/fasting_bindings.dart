import 'package:aman_mobile/src/features/fasting/presentation/controllers/fasting_controller.dart';
import 'package:get/get.dart';

class FastingBindings extends Bindings {
  @override
  void dependencies() {
    Get.put(FastingController());
  }
}
