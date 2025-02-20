import 'package:aman_mobile/src/features/zakat_calculator/presentation/controllers/zakat_controller.dart';
import 'package:get/get.dart';

class ZakatBindings extends Bindings {
  @override
  void dependencies() {
    Get.put(ZakatController());
  }
}
