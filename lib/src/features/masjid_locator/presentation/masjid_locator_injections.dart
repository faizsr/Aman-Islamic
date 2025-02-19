import 'package:aman_mobile/src/core/di/dependency_injection.dart';
import 'package:aman_mobile/src/features/masjid_locator/data/data_sources/remote/mosques_remote_data_source.dart';
import 'package:aman_mobile/src/features/masjid_locator/data/data_sources/remote/mosques_remote_data_source_impl.dart';
import 'package:aman_mobile/src/features/masjid_locator/data/repositories/mosque_repository_impl.dart';
import 'package:aman_mobile/src/features/masjid_locator/domain/repositories/mosque_repository.dart';
import 'package:aman_mobile/src/features/masjid_locator/domain/usecases/fetch_all_mosques_usecase.dart';
import 'package:aman_mobile/src/features/masjid_locator/domain/usecases/fetch_road_distance_usecase.dart';
import 'package:aman_mobile/src/features/masjid_locator/presentation/controllers/masjid_locator_controller.dart';
import 'package:get/get.dart';

Future<void> initMasjidLocatorInjections() async {
  // Remote Data Source
  sl.registerLazySingleton<MosquesRemoteDataSource>(
    () => MosquesRemoteDataSourceImpl(),
  );

  // Repository
  sl.registerLazySingleton<MosqueRepository>(
    () => MosqueRepositoryImpl(mosquesRemoteDataSource: sl()),
  );

  // Usecase
  sl.registerLazySingleton(
    () => FetchAllMosquesUsecase(mosqueRepository: sl()),
  );
  sl.registerLazySingleton(
    () => FetchRoadDistanceUsecase(mosqueRepository: sl()),
  );

  // Controller
  Get.put(
    MasjidLocatorController(
      fetchAllMosquesUsecase: sl(),
      fetchRoadDistanceUsecase: sl(),
    ),
  );
}
