import 'package:aman_mobile/src/core/di/dependency_injection.dart';
import 'package:aman_mobile/src/features/quran/data/data_sources/local/quran_db_helper.dart';
import 'package:aman_mobile/src/features/quran/data/data_sources/local/quran_local_data_source.dart';
import 'package:aman_mobile/src/features/quran/data/data_sources/local/quran_local_data_source_impl.dart';
import 'package:aman_mobile/src/features/quran/data/data_sources/remote/quran_remote_data_source.dart';
import 'package:aman_mobile/src/features/quran/data/data_sources/remote/quran_remote_data_source_impl.dart';
import 'package:aman_mobile/src/features/quran/data/repositories/quran_repository_impl.dart';
import 'package:aman_mobile/src/features/quran/domain/repositories/quran_repository.dart';
import 'package:aman_mobile/src/features/quran/domain/usecases/fetch_all_juz_usecase.dart';
import 'package:aman_mobile/src/features/quran/domain/usecases/fetch_all_surah_usecase.dart';
import 'package:aman_mobile/src/features/quran/domain/usecases/fetch_quran_settings_usecase.dart';
import 'package:aman_mobile/src/features/quran/domain/usecases/fetch_saved_recitors_usecase.dart';
import 'package:aman_mobile/src/features/quran/domain/usecases/fetch_whole_quran_usecase.dart';
import 'package:aman_mobile/src/features/quran/domain/usecases/save_quran_settings_usecase.dart';
import 'package:aman_mobile/src/features/quran/presentation/controllers/audio_controller.dart';
import 'package:aman_mobile/src/features/quran/presentation/controllers/quran_controller.dart';
import 'package:get/get.dart';

Future<void> initQuranInjections() async {
  // Registering quran local db
  sl.registerLazySingleton<QuranDbHelper>(() => QuranDbHelper());
  await sl<QuranDbHelper>().initDatabase();

  // Remote Data Source
  sl.registerLazySingleton<QuranRemoteDataSource>(
    () => QuranRemoteDataSourceImpl(),
  );
  // Local Data Source
  sl.registerLazySingleton<QuranLocalDataSource>(
    () => QuranLocalDataSourceImpl(quranDbHelper: sl()),
  );

  // Repository
  sl.registerLazySingleton<QuranRepository>(
    () => QuranRepositoryImpl(
      quranLocalDataSource: sl(),
      quranRemoteDataSource: sl(),
    ),
  );

  // Usecase
  sl.registerLazySingleton(
    () => FetchAllSurahUsecase(quranRepository: sl()),
  );
  sl.registerLazySingleton(
    () => FetchAllJuzUsecase(quranRepository: sl()),
  );
  sl.registerLazySingleton(
    () => FetchWholeQuranUsecase(quranRepository: sl()),
  );
  sl.registerLazySingleton(
    () => FetchSavedLangsUsecase(quranRepository: sl()),
  );
  sl.registerLazySingleton(
    () => FetchQuranSettingsUsecase(quranRepository: sl()),
  );
  sl.registerLazySingleton(
    () => SaveQuranSettingsUsecase(quranRepository: sl()),
  );

  // Controller
  Get.put(
    QuranController(
      fetchAllJuzUsecase: sl(),
      fetchAllSurahUsecase: sl(),
      fetchWholeQuranUsecase: sl(),
      addToCalendarUsecase: sl(),
      fetchSavedLangsUsecase: sl(),
      fetchQuranSettingsUsecase: sl(),
      saveQuranSettingsUsecase: sl(),
    ),
  );
  Get.put(
    AudioController(),
  );
}
