import 'package:aman_mobile/src/core/di/dependency_injection.dart';
import 'package:aman_mobile/src/features/profile/data/data_sources/user/user_remote_data_source.dart';
import 'package:aman_mobile/src/features/profile/data/data_sources/user/user_remote_data_source_impl.dart';
import 'package:aman_mobile/src/features/profile/data/repositories/user_repository_impl.dart';
import 'package:aman_mobile/src/features/profile/domain/repositories/user_repository.dart';
import 'package:aman_mobile/src/features/profile/domain/usecases/fetch_rewards_usecase.dart';
import 'package:aman_mobile/src/features/profile/presentation/controllers/user_controller.dart';
import 'package:get/get.dart';

Future<void> initUserInjections() async {
  // Remote Data Source
  sl.registerLazySingleton<UserRemoteDataSource>(
    () => UserRemoteDataSourceImpl(authLocalDataSource: sl()),
  );

  // Repository
  sl.registerLazySingleton<UserRepository>(
    () => UserRepositoryImpl(userRemoteDataSource: sl()),
  );

  // Usecase
  sl.registerLazySingleton(
    () => FetchRewardsUsecase(userRepository: sl()),
  );

  // Controller
  Get.put(UserController(fetchRewardsUsecase: sl()));
}
