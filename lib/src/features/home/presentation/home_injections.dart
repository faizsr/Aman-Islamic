import 'package:aman_mobile/src/core/di/dependency_injection.dart';
import 'package:aman_mobile/src/features/calendar/data/data_sources/local/calendar_db_helper.dart';
import 'package:aman_mobile/src/features/calendar/data/data_sources/local/calendar_local_data_source.dart';
import 'package:aman_mobile/src/features/calendar/data/data_sources/local/calendar_local_data_source_impl.dart';
import 'package:aman_mobile/src/features/calendar/data/data_sources/remote/calendar_remote_data_source.dart';
import 'package:aman_mobile/src/features/calendar/data/data_sources/remote/calendar_remote_data_source_impl.dart';
import 'package:aman_mobile/src/features/calendar/data/repositories/calendar_repository_impl.dart';
import 'package:aman_mobile/src/features/calendar/domain/repositories/calendar_repository.dart';
import 'package:aman_mobile/src/features/calendar/domain/usecases/fetch_calendar_by_year_usecase.dart';
import 'package:aman_mobile/src/features/calendar/presentation/controllers/calendar_controller.dart';
import 'package:aman_mobile/src/features/home/data/data_sources/local/99_names/names_local_data_source.dart';
import 'package:aman_mobile/src/features/home/data/data_sources/local/99_names/names_local_data_source_impl.dart';
import 'package:aman_mobile/src/features/home/data/data_sources/local/duas/duas_local_data_source.dart';
import 'package:aman_mobile/src/features/home/data/data_sources/local/duas/duas_local_data_source_impl.dart';
import 'package:aman_mobile/src/features/home/data/data_sources/local/location/location_local_data_source.dart';
import 'package:aman_mobile/src/features/home/data/data_sources/local/location/location_local_data_source_impl.dart';
import 'package:aman_mobile/src/features/home/data/data_sources/remote/location/location_remote_data_source.dart';
import 'package:aman_mobile/src/features/home/data/data_sources/remote/location/location_remote_data_source_impl.dart';
import 'package:aman_mobile/src/features/home/data/data_sources/remote/qibla/qibla_remote_data_source.dart';
import 'package:aman_mobile/src/features/home/data/data_sources/remote/qibla/qibla_remote_data_source_impl.dart';
import 'package:aman_mobile/src/features/home/data/data_sources/remote/reward/reward_remote_data_source.dart';
import 'package:aman_mobile/src/features/home/data/data_sources/remote/reward/reward_remote_data_source_impl.dart';
import 'package:aman_mobile/src/features/home/data/models/location_model.dart';
import 'package:aman_mobile/src/features/home/data/repositories/duas_repository_impl.dart';
import 'package:aman_mobile/src/features/home/data/repositories/location_repository_impl.dart';
import 'package:aman_mobile/src/features/home/data/repositories/names_repository_impl.dart';
import 'package:aman_mobile/src/features/home/data/repositories/qibla_repository_impl.dart';
import 'package:aman_mobile/src/features/home/data/repositories/reward_repository_impl.dart';
import 'package:aman_mobile/src/features/home/domain/repositories/duas_repository.dart';
import 'package:aman_mobile/src/features/home/domain/repositories/location_repository.dart';
import 'package:aman_mobile/src/features/home/domain/repositories/names_repository.dart';
import 'package:aman_mobile/src/features/home/domain/repositories/qibla_repository.dart';
import 'package:aman_mobile/src/features/home/domain/repositories/reward_repository.dart';
import 'package:aman_mobile/src/features/home/domain/usecases/add_to_calendar_usecase.dart';
import 'package:aman_mobile/src/features/home/domain/usecases/connect_reward_socket_usecase.dart';
import 'package:aman_mobile/src/features/home/domain/usecases/disconnect_reward_socket_usecase.dart';
import 'package:aman_mobile/src/features/home/domain/usecases/fetch_all_99_names_of_allah_usecase.dart';
import 'package:aman_mobile/src/features/home/domain/usecases/fetch_all_duas_usecase.dart';
import 'package:aman_mobile/src/features/home/domain/usecases/get_calendar_usecase.dart';
import 'package:aman_mobile/src/features/home/domain/usecases/get_location_usecase.dart';
import 'package:aman_mobile/src/features/home/domain/usecases/get_qibla_direction_usecase.dart';
import 'package:aman_mobile/src/features/home/domain/usecases/get_reward_history_usecase.dart';
import 'package:aman_mobile/src/features/home/domain/usecases/get_timezone_usecase.dart';
import 'package:aman_mobile/src/features/home/domain/usecases/listen_reward_stream_usecase.dart';
import 'package:aman_mobile/src/features/home/domain/usecases/save_location_usecase.dart';
import 'package:aman_mobile/src/features/home/domain/usecases/search_location_usecase.dart';
import 'package:aman_mobile/src/features/home/presentation/controllers/home_controller.dart';
import 'package:aman_mobile/src/features/home/presentation/controllers/prayer_times_controller.dart';
import 'package:aman_mobile/src/features/home/presentation/controllers/reward_controller.dart';
import 'package:aman_mobile/src/features/prayer/presentation/controller/youtube_video_controller.dart';
import 'package:get/get.dart';
import 'package:hive_ce/hive.dart';

Future<void> initHomeInjections() async {
  // Registering calendar local db
  sl.registerLazySingleton<CalendarDbHelper>(() => CalendarDbHelper());
  await sl<CalendarDbHelper>().initDatabase();

  // Opening hive lazybox
  Hive.registerAdapter(LocationModelAdapter());
  await Hive.openLazyBox<LocationModel>('location');

  // Local Data Source
  sl.registerLazySingleton<DuasLocalDataSource>(
    () => DuasLocalDataSourceImpl(),
  );
  sl.registerLazySingleton<NamesLocalDataSource>(
    () => NamesLocalDataSourceImpl(),
  );
  sl.registerLazySingleton<LocationLocalDataSource>(
    () => LocationLocalDataSourceImpl(),
  );
  sl.registerLazySingleton<CalendarLocalDataSource>(
    () => CalendarLocalDataSourceImpl(calendarDbHelper: sl()),
  );

  // Remote Data Source
  sl.registerLazySingleton<CalendarRemoteDataSource>(
    () => CalendarRemoteDataSourceImpl(authLocalDataSource: sl()),
  );
  sl.registerLazySingleton<LocationRemoteDataSource>(
    () => LocationRemoteDataSourceImpl(),
  );
  sl.registerLazySingleton<QiblaRemoteDataSource>(
    () => QiblaRemoteDataSourceImpl(),
  );
  sl.registerLazySingleton<RewardRemoteDataSource>(
    () => RewardRemoteDataSourceImpl(authLocalDataSource: sl()),
  );

  // Repository
  sl.registerLazySingleton<CalendarRepository>(
    () => CalendarRepositoryImpl(
      calendarRemoteDataSource: sl(),
      calendarLocalDataSource: sl(),
    ),
  );
  sl.registerLazySingleton<DuasRepository>(
    () => DuasRepositoryImpl(duasLocalDataSource: sl()),
  );
  sl.registerLazySingleton<NamesRepository>(
    () => NamesRepositoryImpl(namesLocalDataSource: sl()),
  );
  sl.registerLazySingleton<LocationRepository>(
    () => LocationRepositoryImpl(
      locationLocalDataSource: sl(),
      locationRemoteDataSource: sl(),
    ),
  );
  sl.registerLazySingleton<QiblaRepository>(
    () => QiblaRepositoryImpl(qiblaRemoteDataSource: sl()),
  );
  sl.registerLazySingleton<RewardRepository>(
    () => RewardRepositoryImpl(
      rewardRemoteDataSource: sl(),
      authLocalDataSource: sl(),
    ),
  );

  // Usecase
  sl.registerLazySingleton(
    () => FetchCalendarByYearUsecase(calendarRepository: sl()),
  );
  sl.registerLazySingleton(
    () => FetchAllDuasUsecase(duasRepository: sl()),
  );
  sl.registerLazySingleton(
    () => FetchAll99NamesOfAllahUsecase(namesRepository: sl()),
  );
  sl.registerLazySingleton(
    () => GetLocationUsecase(locationRepository: sl()),
  );
  sl.registerLazySingleton(
    () => SaveLocationUsecase(locationRepository: sl()),
  );
  sl.registerLazySingleton(
    () => GetQiblaDirectionUsecase(qiblaRepository: sl()),
  );
  sl.registerLazySingleton(
    () => AddToCalendarUsecase(rewardRepository: sl()),
  );
  sl.registerLazySingleton(
    () => GetCalendarUsecase(rewardRepository: sl()),
  );
  sl.registerLazySingleton(
    () => GetRewardHistoryUsecase(rewardRepository: sl()),
  );
  sl.registerLazySingleton(
    () => ConnectRewardSocketUsecase(rewardRepository: sl()),
  );
  sl.registerLazySingleton(
    () => DisconnectRewardSocketUsecase(rewardRepository: sl()),
  );
  sl.registerLazySingleton(
    () => ListenRewardStreamUsecase(rewardRepository: sl()),
  );
  sl.registerLazySingleton(
    () => SearchLocationUsecase(locationRepository: sl()),
  );
  sl.registerLazySingleton(
    () => GetTimezoneUsecase(locationRepository: sl()),
  );

  // Controller
  Get.put(HomeController(
    getLocationUsecase: sl(),
    saveLocationUsecase: sl(),
  ));
  Get.put(CalendarController(
    fetchCalendarByYearUsecase: sl(),
  ));
  Get.put(PrayerTimesController(
    fetchCalendarByYearUsecase: sl(),
  ));
  Get.put(RewardController(
    addToCalendarUsecase: sl(),
    getCalendarUsecase: sl(),
    getRewardHistoryUsecase: sl(),
    connectRewardSocketUsecase: sl(),
    disconnectRewardSocketUsecase: sl(),
    listenRewardStreamUsecase: sl(),
    fetchCurrentUserUsecase: sl(),
  ));
  Get.put(YoutubeVideoController());
}
