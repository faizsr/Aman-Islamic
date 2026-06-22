import 'dart:async';
import 'dart:developer';
import 'dart:math' as math;

import 'package:aman_mobile/src/core/di/dependency_injection.dart';
import 'package:aman_mobile/src/core/helper/timezone_helper.dart';
import 'package:aman_mobile/src/core/services/background_services.dart';
import 'package:aman_mobile/src/core/services/notification_services.dart';
import 'package:aman_mobile/src/core/services/permission_service.dart';
import 'package:aman_mobile/src/features/calendar/presentation/controllers/calendar_controller.dart';
import 'package:aman_mobile/src/features/hadith/data/models/hadith_model.dart';
import 'package:aman_mobile/src/features/home/data/models/location_model.dart';
import 'package:aman_mobile/src/features/home/domain/usecases/fetch_hadith_by_number_usecase.dart';
import 'package:aman_mobile/src/features/home/domain/usecases/fetch_nearest_mosque_usecase.dart';
import 'package:aman_mobile/src/features/home/domain/usecases/get_location_usecase.dart';
import 'package:aman_mobile/src/features/home/domain/usecases/save_location_usecase.dart';
import 'package:aman_mobile/src/features/home/presentation/controllers/prayer_times_controller.dart';
import 'package:aman_mobile/src/features/masjid_locator/data/models/mosque_model.dart';
import 'package:get/get.dart';
import 'package:geolocator/geolocator.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:flutter_timezone/flutter_timezone.dart';
import 'package:timezone/data/latest_all.dart' as tz;

class HomeController extends GetxController {
  final GetLocationUsecase getLocationUsecase;
  final SaveLocationUsecase saveLocationUsecase;
  final FetchHadithByNumberUsecase fetchHadithByNumberUsecase;
  final FetchNearestMosqueUsecase fetchNearestMosqueUsecase;

  HomeController({
    required this.getLocationUsecase,
    required this.saveLocationUsecase,
    required this.fetchHadithByNumberUsecase,
    required this.fetchNearestMosqueUsecase,
  });

  final PermissionService permissionService = PermissionService();
  final NotiServices notiServices = NotiServices();

  StreamSubscription<Position>? _positionStreamSubscription;

  static const int _significantDistanceThreshold = 100;

  RxDouble longitude = 0.0.obs;
  RxDouble latitude = 0.0.obs;
  Rx<LocationModel?> location = LocationModel().obs;
  RxBool isLocationChanged = false.obs;
  Rx<HadithModel> dailyHadith = HadithModel().obs;
  RxBool isLoading = RxBool(false);
  Rx<MosqueModel> nearestMosque = MosqueModel().obs;
  RxBool mosqueLoading = RxBool(false);

  RxBool locationEnabled = RxBool(false);
  RxBool notificationEnabled = RxBool(false);

  @override
  void onInit() async {
    fetchDailyHadith();
    await requestPermissions();
    await _initializeLocation(false);
    super.onInit();
  }

  @override
  void onClose() {
    _positionStreamSubscription?.cancel();
    super.onClose();
  }

  Future<void> _initializeLocation(bool isManual) async {
    // First, try to get cached location
    final cachedLocation = await getLocationUsecase.call();
    if (cachedLocation != null && cachedLocation.place != 'Unknown') {
      location.value = cachedLocation;
      longitude.value = cachedLocation.longitude;
      latitude.value = cachedLocation.latitude;
      log('Cached Location: ${cachedLocation.toJson()}');

      // Start monitoring for location changes
      if (!isManual) _startLocationMonitoring();
    } else {
      // If no cached location, get current location
      await getCurrentLocation();
    }
    // Fetching nearest mosque after location found
    fetchNearestMosque();
  }

  Future<void> _startLocationMonitoring() async {
    final isGranted = await checkLocationPermission();
    if (!isGranted) return;

    final LocationSettings locationSettings = LocationSettings(
      accuracy: LocationAccuracy.high,
      distanceFilter: _significantDistanceThreshold,
    );

    _positionStreamSubscription =
        Geolocator.getPositionStream(locationSettings: locationSettings).listen(
          (Position position) {
            _handleLocationUpdate(position);
          },
        );
  }

  void _handleLocationUpdate(Position newPosition) {
    log('Current Location: ${location.value?.toJson()}');
    if (location.value == null) return;

    final double distance = Geolocator.distanceBetween(
      latitude.value,
      longitude.value,
      newPosition.latitude,
      newPosition.longitude,
    );

    if (distance >= _significantDistanceThreshold) {
      isLocationChanged.value = true;
      longitude.value = newPosition.longitude;
      latitude.value = newPosition.latitude;
      log('from _handleLocationUpdate function');
      saveLocation();
    }
  }

  Future<void> requestPermissions() async {
    await permissionService.requestAllPermissions();
    await checkNotiPermission();
  }

  Future<bool> checkLocationPermission([bool manualRequest = false]) async {
    var permission = Permission.location;
    var result = await permissionService.checkPermissionStatus(permission);
    if (result == PermissionStatus.denied) {
      log('Location Denied');
      locationEnabled(false);
      if (manualRequest) await openAppSettings();
    } else if (result == PermissionStatus.permanentlyDenied) {
      log('Location Denied Forever');
      locationEnabled(false);
      if (manualRequest) await openAppSettings();
    } else if (result == PermissionStatus.granted) {
      log('Location Permission Granted');
      locationEnabled(true);
      return true;
    }
    return false;
  }

  Future<void> checkNotiPermission([bool manualRequest = false]) async {
    var permission = Permission.notification;
    var result = await permissionService.checkPermissionStatus(permission);
    if (result == PermissionStatus.denied) {
      log('Notification Denied');
      notificationEnabled(false);
      if (manualRequest) await openAppSettings();
    } else if (result == PermissionStatus.permanentlyDenied) {
      log('Notification Denied Forever');
      notificationEnabled(false);
      if (manualRequest) await openAppSettings();
    } else if (result == PermissionStatus.granted) {
      log('Notification Permission Granted');
      notificationEnabled(true);
      schedulePrayerNotifications();
    }
  }

  Future<void> disableNotification() async {
    notiServices.cancelAllNoti();
    notificationEnabled(false);
  }

  Future<void> getCurrentLocation() async {
    final isGranted = await checkLocationPermission();
    if (isGranted) {
      Position position = await Geolocator.getCurrentPosition(
        locationSettings: LocationSettings(
          accuracy: LocationAccuracy.high,
          distanceFilter: 100,
        ),
      );
      longitude.value = position.longitude;
      latitude.value = position.latitude;
      log('From here getCurrentLocation function');
      await saveLocation();
      _startLocationMonitoring();
    }
  }

  Future<void> saveLocation({
    bool isManual = false,
    String? timezone,
    double? lon,
    double? lat,
  }) async {
    await saveLocationUsecase.call(
      lon ?? longitude.value,
      lat ?? latitude.value,
    );
    await _initializeLocation(isManual);
    _refresh(isManual, timezone);
  }

  void _refresh(bool isManual, String? timezone) async {
    log('Timezone: $timezone');
    _saveTimezone(isManual, timezone);
    final prayerTimesCtlr = Get.find<PrayerTimesController>();
    final calendarCtlr = Get.find<CalendarController>();
    prayerTimesCtlr.fetchCurrentYearPrayerTimes(true, false);
    calendarCtlr.fetchByYear(false);
    schedulePrayerNotifications();
  }

  Future<void> _saveTimezone(bool isManual, String? newTimezone) async {
    if (isManual && newTimezone != null) {
      sl<TimezoneHelper>().saveTimezone(newTimezone);
    } else {
      tz.initializeTimeZones();
      final timezone = await FlutterTimezone.getLocalTimezone();
      log('New Timezone: $timezone');
      sl<TimezoneHelper>().saveTimezone(timezone);
    }
  }

  Future<void> fetchDailyHadith() async {
    isLoading(true);
    final random = math.Random();
    final number = random.nextInt(4000);
    final result = await fetchHadithByNumberUsecase.call(number);
    if (result != null) dailyHadith.value = result;
    isLoading(false);
  }

  Future<void> fetchNearestMosque() async {
    log('Fetching nearby: ${longitude.value} ${latitude.value}');
    mosqueLoading(true);
    final result = await fetchNearestMosqueUsecase.call(
      longitude.value,
      latitude.value,
    );
    if (result != null) nearestMosque.value = result;
    mosqueLoading(false);
  }
}
