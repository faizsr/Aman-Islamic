import 'package:aman_mobile/src/core/di/dependency_injection.dart';
import 'package:aman_mobile/src/features/auth/data/data_sources/local/auth_local_data_source.dart';
import 'package:aman_mobile/src/features/auth/data/data_sources/local/auth_local_data_source_impl.dart';
import 'package:aman_mobile/src/features/auth/data/data_sources/remote/auth_remote_data_source.dart';
import 'package:aman_mobile/src/features/auth/data/data_sources/remote/auth_remote_data_source_impl.dart';
import 'package:aman_mobile/src/features/auth/data/repositories/auth_repository_impl.dart';
import 'package:aman_mobile/src/features/auth/domain/repositories/auth_repository.dart';
import 'package:aman_mobile/src/features/auth/domain/usecases/fetch_current_user_usecase.dart';
import 'package:aman_mobile/src/features/auth/domain/usecases/get_signed_in_status_usecase.dart';
import 'package:aman_mobile/src/features/auth/domain/usecases/log_out_usecase.dart';
import 'package:aman_mobile/src/features/auth/domain/usecases/resend_otp_usecase.dart';
import 'package:aman_mobile/src/features/auth/domain/usecases/save_access_token_usecase.dart';
import 'package:aman_mobile/src/features/auth/domain/usecases/save_refresh_token_usecase.dart';
import 'package:aman_mobile/src/features/auth/domain/usecases/save_signed_in_status_usecase.dart';
import 'package:aman_mobile/src/features/auth/domain/usecases/sign_in_with_email_usecase.dart';
import 'package:aman_mobile/src/features/auth/domain/usecases/sign_in_with_google_usecase.dart';
import 'package:aman_mobile/src/features/auth/domain/usecases/sign_in_with_phone_usecase.dart';
import 'package:aman_mobile/src/features/auth/domain/usecases/sign_up_usecase.dart';
import 'package:aman_mobile/src/features/auth/domain/usecases/verify_otp_usecase.dart';
import 'package:aman_mobile/src/features/auth/presentation/controllers/auth_controller.dart';
import 'package:get/get.dart';

Future<void> initAuthInjections() async {
  // Local Data Source
  sl.registerLazySingleton<AuthLocalDataSource>(
    () => AuthLocalDataSourceImpl(),
  );

  // Remote Data Source
  sl.registerLazySingleton<AuthRemoteDataSource>(
    () => AuthRemoteDataSourceImpl(authLocalDataSource: sl()),
  );

  // Repository
  sl.registerLazySingleton<AuthRepository>(
    () => AuthRepositoryImpl(
      authLocalDataSource: sl(),
      authRemoteDataSource: sl(),
    ),
  );

  // Usecase
  sl.registerLazySingleton(
    () => SignInWithEmailUsecase(authRepository: sl()),
  );
  sl.registerLazySingleton(
    () => SignInWithGoogleUsecase(authRepository: sl()),
  );
  sl.registerLazySingleton(
    () => SignInWithPhoneUsecase(authRepository: sl()),
  );
  sl.registerLazySingleton(
    () => SignUpUsecase(authRepository: sl()),
  );
  sl.registerLazySingleton(
    () => VerifyOtpUsecase(authRepository: sl()),
  );
  sl.registerLazySingleton(
    () => ResendOtpUsecase(authRepository: sl()),
  );
  sl.registerLazySingleton(
    () => LogOutUsecase(authRepository: sl()),
  );
  sl.registerLazySingleton(
    () => GetSignedInStatusUsecase(authRepository: sl()),
  );
  sl.registerLazySingleton(
    () => SaveSignedInStatusUsecase(authRepository: sl()),
  );
  sl.registerLazySingleton(
    () => SaveAccessTokenUsecase(authRepository: sl()),
  );
  sl.registerLazySingleton(
    () => SaveRefreshTokenUsecase(authRepository: sl()),
  );
  sl.registerLazySingleton(
    () => FetchCurrentUserUsecase(authRepository: sl()),
  );

  // Controller
  Get.put(AuthController(
    logOutUsecase: sl(),
    resendOtpUsecase: sl(),
    signInWithEmailUsecase: sl(),
    signInWithGoogleUsecase: sl(),
    signInWithPhoneUsecase: sl(),
    signUpUsecase: sl(),
    verifyOtpUsecase: sl(),
    getSignedInStatusUsecase: sl(),
    saveSignedInStatusUsecase: sl(),
    saveAccessTokenUsecase: sl(),
    saveRefreshTokenUsecase: sl(),
    fetchCurrentUserUsecase: sl(),
  ));
}
