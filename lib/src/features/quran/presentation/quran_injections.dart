import 'package:aman_mobile/src/core/di/dependency_injection.dart';
import 'package:aman_mobile/src/features/quran/data/data_sources/local/quran_local_data_source.dart';
import 'package:aman_mobile/src/features/quran/data/data_sources/local/quran_local_data_source_impl.dart';
import 'package:aman_mobile/src/features/quran/data/repositories/quran_repository_impl.dart';
import 'package:aman_mobile/src/features/quran/domain/repositories/quran_repository.dart';
import 'package:aman_mobile/src/features/quran/domain/usecases/fetch_all_juz_usecase.dart';
import 'package:aman_mobile/src/features/quran/domain/usecases/fetch_all_surah_usecase.dart';
import 'package:aman_mobile/src/features/quran/presentation/controllers/quran_controller.dart';
import 'package:get/get.dart';

Future<void> initQuranInjections() async {
  // Remote Data Source
  sl.registerLazySingleton<QuranLocalDataSource>(
    () => QuranLocalDataSourceImpl(),
  );

  // Repository
  sl.registerLazySingleton<QuranRepository>(
    () => QuranRepositoryImpl(quranLocalDataSource: sl()),
  );

  // Usecase
  sl.registerLazySingleton(
    () => FetchAllSurahUsecase(quranRepository: sl()),
  );
  sl.registerLazySingleton(
    () => FetchAllJuzUsecase(quranRepository: sl()),
  );

  // Controller
  Get.put(
    QuranController(fetchAllJuzUsecase: sl(), fetchAllSurahUsecase: sl()),
  );
}
