import 'package:aman_mobile/src/core/di/dependency_injection.dart';
import 'package:aman_mobile/src/features/calendar/presentation/controllers/fasting_controller.dart';
import 'package:get/get.dart';

class FastingBindings extends Bindings {
  @override
  void dependencies() {
    Get.put(
      FastingController(
        addToCalendarUsecase: sl(),
        getCalendarUsecase: sl(),
      ),
    );
  }
}
