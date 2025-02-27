import 'package:aman_mobile/src/core/di/dependency_injection.dart';
import 'package:aman_mobile/src/features/calender/presentation/controllers/fasting_controller.dart';
import 'package:get/get.dart';

class FastingBindings extends Bindings {
  @override
  void dependencies() {
    Get.put(
      FastingController(
        addToCalenderUsecase: sl(),
        getCalendarUsecase: sl(),
      ),
    );
  }
}
