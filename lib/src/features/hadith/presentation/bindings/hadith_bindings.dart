import 'package:aman_mobile/src/core/di/dependency_injection.dart';
import 'package:aman_mobile/src/features/hadith/presentation/controllers/hadith_controller.dart';
import 'package:get/get.dart';

class HadithBindings extends Bindings {
  @override
  void dependencies() {
    Get.put(
      HadithController(
        fetchAllHadithBooksUsecase: sl(),
        fetchAllHadithChaptersUsecase: sl(),
        fetchAllHadithsUsecase: sl(),
        addToCalenderUsecase: sl(),
      ),
    );
  }
}
