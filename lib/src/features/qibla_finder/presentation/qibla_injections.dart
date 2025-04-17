import 'package:aman_mobile/src/core/di/dependency_injection.dart';
import 'package:aman_mobile/src/features/qibla_finder/data/data_sources/remote/qibla_remote_data_source.dart';
import 'package:aman_mobile/src/features/qibla_finder/data/data_sources/remote/qibla_remote_data_source_impl.dart';
import 'package:aman_mobile/src/features/qibla_finder/data/repositories/qibla_repository_impl.dart';
import 'package:aman_mobile/src/features/qibla_finder/domain/repositories/qibla_repository.dart';
import 'package:aman_mobile/src/features/qibla_finder/domain/usecases/get_qibla_direction_usecase.dart';

Future<void> initQiblaInjections() async {
  // Remote Data Source
  sl.registerLazySingleton<QiblaRemoteDataSource>(
    () => QiblaRemoteDataSourceImpl(),
  );

  // Repository
  sl.registerLazySingleton<QiblaRepository>(
    () => QiblaRepositoryImpl(qiblaRemoteDataSource: sl()),
  );

  // Usecase
  sl.registerLazySingleton(
    () => GetQiblaDirectionUsecase(qiblaRepository: sl()),
  );
}
