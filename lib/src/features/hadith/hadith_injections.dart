import 'package:aman_mobile/src/core/di/dependency_injection.dart';
import 'package:aman_mobile/src/features/hadith/data/data_sources/remote/hadith_remote_data_source.dart';
import 'package:aman_mobile/src/features/hadith/data/data_sources/remote/hadith_remote_data_source_impl.dart';
import 'package:aman_mobile/src/features/hadith/data/repositories/hadith_repository_impl.dart';
import 'package:aman_mobile/src/features/hadith/domain/repositories/hadith_repository.dart';
import 'package:aman_mobile/src/features/hadith/domain/usecases/fetch_all_hadith_books_usecase.dart';
import 'package:aman_mobile/src/features/hadith/domain/usecases/fetch_all_hadith_chapters_usecase.dart';
import 'package:aman_mobile/src/features/hadith/domain/usecases/fetch_all_hadiths_usecase.dart';

Future<void> initHadithInjections() async {
  // Remote Data Source
  sl.registerLazySingleton<HadithRemoteDataSource>(
    () => HadithRemoteDataSourceImpl(),
  );

  // Repository
  sl.registerLazySingleton<HadithRepository>(
    () => HadithRepositoryImpl(
      hadithRemoteDataSource: sl(),
    ),
  );

  // Usecase
  sl.registerLazySingleton(
    () => FetchAllHadithBooksUsecase(hadithRepository: sl()),
  );
  sl.registerLazySingleton(
    () => FetchAllHadithChaptersUsecase(hadithRepository: sl()),
  );
  sl.registerLazySingleton(
    () => FetchAllHadithsUsecase(hadithRepository: sl()),
  );
}
