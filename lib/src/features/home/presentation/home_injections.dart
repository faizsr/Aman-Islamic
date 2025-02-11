import 'package:aman_mobile/src/core/di/dependency_injection.dart';
import 'package:aman_mobile/src/features/calender/data/data_sources/remote/calender_data_source.dart';
import 'package:aman_mobile/src/features/calender/data/data_sources/remote/calender_data_source_impl.dart';
import 'package:aman_mobile/src/features/calender/data/repositories/calender_repository_imp.dart';
import 'package:aman_mobile/src/features/calender/domain/repositories/calender_repository.dart';
import 'package:aman_mobile/src/features/calender/domain/usecases/fetch_calender_by_year_usecase.dart';
import 'package:aman_mobile/src/features/calender/presentation/controllers/calender_controller.dart';
import 'package:get/get.dart';

Future<void> initHomeInjections() async {
  // Remote Data Source
  sl.registerLazySingleton<CalenderDataSource>(
    () => CalenderDataSourceImpl(),
  );

  // Repository
  sl.registerLazySingleton<CalenderRepository>(
    () => CalenderRepositoryImp(calenderDataSource: sl()),
  );

  // Usecase
  sl.registerLazySingleton(
    () => FetchCalenderByYearUsecase(calenderRepository: sl()),
  );

  // Controller
  Get.put(
    CalenderController(fetchCalenderByYearUsecase: sl()),
  );
}
