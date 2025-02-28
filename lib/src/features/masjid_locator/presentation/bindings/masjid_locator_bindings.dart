import 'package:aman_mobile/src/core/di/dependency_injection.dart';
import 'package:aman_mobile/src/features/masjid_locator/presentation/controllers/masjid_locator_controller.dart';
import 'package:get/instance_manager.dart';

class MasjidLocatorBindings extends Bindings {
  @override
  void dependencies() {
    Get.put(
      MasjidLocatorController(
        fetchAllMosquesUsecase: sl(),
        fetchRoadDistanceUsecase: sl(),
      ),
    );
  }
}
