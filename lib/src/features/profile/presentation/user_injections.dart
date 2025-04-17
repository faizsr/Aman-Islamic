import 'package:aman_mobile/src/core/di/dependency_injection.dart';
import 'package:aman_mobile/src/features/profile/data/data_sources/user/local/user_local_data_source.dart';
import 'package:aman_mobile/src/features/profile/data/data_sources/user/local/user_local_data_source_impl.dart';
import 'package:aman_mobile/src/features/profile/data/data_sources/user/remote/user_remote_data_source.dart';
import 'package:aman_mobile/src/features/profile/data/data_sources/user/remote/user_remote_data_source_impl.dart';
import 'package:aman_mobile/src/features/profile/data/repositories/user_repository_impl.dart';
import 'package:aman_mobile/src/features/profile/domain/repositories/user_repository.dart';
import 'package:aman_mobile/src/features/profile/domain/usecases/fetch_rewards_usecase.dart';
import 'package:aman_mobile/src/features/profile/domain/usecases/get_app_theme_usecase.dart';
import 'package:aman_mobile/src/features/profile/domain/usecases/save_app_theme_usecase.dart';
import 'package:aman_mobile/src/features/profile/presentation/controllers/user_controller.dart';
import 'package:get/get.dart';

Future<void> initUserInjections() async {
  // Local Data Source
  sl.registerLazySingleton<UserLocalDataSource>(
    () => UserLocalDataSourceImpl(),
  );

  // Remote Data Source
  sl.registerLazySingleton<UserRemoteDataSource>(
    () => UserRemoteDataSourceImpl(authLocalDataSource: sl()),
  );

  // Repository
  sl.registerLazySingleton<UserRepository>(
    () => UserRepositoryImpl(
      userRemoteDataSource: sl(),
      userLocalDataSource: sl(),
    ),
  );

  // Usecase
  sl.registerLazySingleton(
    () => FetchRewardsUsecase(userRepository: sl()),
  );
  sl.registerLazySingleton(
    () => GetAppThemeUsecase(userRepository: sl()),
  );
  sl.registerLazySingleton(
    () => SaveAppThemeUsecase(userRepository: sl()),
  );

  // Controller
  Get.put( UserController(
        fetchRewardsUsecase: sl(),
        getAppThemeUsecase: sl(),
        saveAppThemeUsecase: sl(),
      ));
}
