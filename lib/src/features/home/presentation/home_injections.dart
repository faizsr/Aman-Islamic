import 'package:aman_mobile/src/core/di/dependency_injection.dart';
import 'package:aman_mobile/src/features/calender/data/data_sources/remote/calender_data_source.dart';
import 'package:aman_mobile/src/features/calender/data/data_sources/remote/calender_data_source_impl.dart';
import 'package:aman_mobile/src/features/calender/data/repositories/calender_repository_imp.dart';
import 'package:aman_mobile/src/features/calender/domain/repositories/calender_repository.dart';
import 'package:aman_mobile/src/features/calender/domain/usecases/fetch_calender_by_year_usecase.dart';
import 'package:aman_mobile/src/features/calender/presentation/controllers/calender_controller.dart';
import 'package:aman_mobile/src/features/home/data/data_sources/local/99_names/names_local_data_source.dart';
import 'package:aman_mobile/src/features/home/data/data_sources/local/99_names/names_local_data_source_impl.dart';
import 'package:aman_mobile/src/features/home/data/data_sources/local/duas/duas_local_data_source.dart';
import 'package:aman_mobile/src/features/home/data/data_sources/local/duas/duas_local_data_source_impl.dart';
import 'package:aman_mobile/src/features/home/data/repositories/duas_repository_impl.dart';
import 'package:aman_mobile/src/features/home/data/repositories/names_repository_impl.dart';
import 'package:aman_mobile/src/features/home/domain/repositories/duas_repository.dart';
import 'package:aman_mobile/src/features/home/domain/repositories/names_repository.dart';
import 'package:aman_mobile/src/features/home/domain/usecases/fetch_all_99_names_of_allah_usecase.dart';
import 'package:aman_mobile/src/features/home/domain/usecases/fetch_all_duas_usecase.dart';
import 'package:aman_mobile/src/features/home/presentation/controllers/prayer_times_controller.dart';
import 'package:get/get.dart';

Future<void> initHomeInjections() async {
  // Remote Data Source
  sl.registerLazySingleton<CalenderDataSource>(
    () => CalenderDataSourceImpl(),
  );
  sl.registerLazySingleton<DuasLocalDataSource>(
    () => DuasLocalDataSourceImpl(),
  );
  sl.registerLazySingleton<NamesLocalDataSource>(
    () => NamesLocalDataSourceImpl(),
  );

  // Repository
  sl.registerLazySingleton<CalenderRepository>(
    () => CalenderRepositoryImp(calenderDataSource: sl()),
  );
  sl.registerLazySingleton<DuasRepository>(
    () => DuasRepositoryImpl(duasLocalDataSource: sl()),
  );
  sl.registerLazySingleton<NamesRepository>(
    () => NamesRepositoryImpl(namesLocalDataSource: sl()),
  );

  // Usecase
  sl.registerLazySingleton(
    () => FetchCalenderByYearUsecase(calenderRepository: sl()),
  );
  sl.registerLazySingleton(
    () => FetchAllDuasUsecase(duasRepository: sl()),
  );
  sl.registerLazySingleton(
    () => FetchAll99NamesOfAllahUsecase(namesRepository: sl()),
  );

  // Controller
  Get.put(
    CalenderController(fetchCalenderByYearUsecase: sl()),
  );
  Get.put(
    PrayerTimesController(fetchCalenderByYearUsecase: sl()),
  );
}
