import 'dart:async';
import 'dart:developer';

import 'package:aman_mobile/src/core/di/dependency_injection.dart';
import 'package:aman_mobile/src/core/helper/timezone_helper.dart';
import 'package:aman_mobile/src/core/services/background_services.dart';
import 'package:aman_mobile/src/core/services/permission_service.dart';
import 'package:aman_mobile/src/features/calendar/presentation/controllers/calendar_controller.dart';
import 'package:aman_mobile/src/features/home/data/models/location_model.dart';
import 'package:aman_mobile/src/features/home/domain/usecases/get_location_usecase.dart';
import 'package:aman_mobile/src/features/home/domain/usecases/save_location_usecase.dart';
import 'package:aman_mobile/src/features/home/presentation/controllers/prayer_times_controller.dart';
import 'package:get/get.dart';
import 'package:geolocator/geolocator.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:flutter_timezone/flutter_timezone.dart';
import 'package:timezone/data/latest_all.dart' as tz;

class HomeController extends GetxController {
  final PermissionService permissionService = PermissionService();
  final GetLocationUsecase getLocationUsecase;
  final SaveLocationUsecase saveLocationUsecase;
  StreamSubscription<Position>? _positionStreamSubscription;

  // Configure the minimum distance (in meters) that represents a significant change
  static const int _significantDistanceThreshold = 100;

  HomeController({
    required this.getLocationUsecase,
    required this.saveLocationUsecase,
  });

  RxDouble longitude = 0.0.obs;
  RxDouble latitude = 0.0.obs;
  Rx<LocationModel?> location = LocationModel().obs;
  RxBool isLocationChanged = false.obs;

  @override
  void onInit() async {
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
    if (cachedLocation != null) {
      log('Cached Location: ${cachedLocation.toJson()}');
      location.value = cachedLocation;
      longitude.value = cachedLocation.longitude;
      latitude.value = cachedLocation.latitude;

      // Start monitoring for location changes
      if (!isManual) _startLocationMonitoring();
    } else {
      // If no cached location, get current location
      await getCurrentLocation();
    }
  }

  Future<void> _startLocationMonitoring() async {
    final isGranted = await checkLocationPermission();
    if (!isGranted) return;

    final LocationSettings locationSettings = LocationSettings(
      accuracy: LocationAccuracy.high,
      distanceFilter: _significantDistanceThreshold,
    );

    _positionStreamSubscription = Geolocator.getPositionStream(
      locationSettings: locationSettings,
    ).listen((Position position) {
      _handleLocationUpdate(position);
    });
  }

  void _handleLocationUpdate(Position newPosition) {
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
      saveLocation();
    }
  }

  Future<void> requestPermissions() async {
    await permissionService.requestAllPermissions();
    await checkNotiPermission();
  }

  Future<bool> checkLocationPermission() async {
    var permission = Permission.location;
    var result = await permissionService.checkPermissionStatus(permission);
    if (result == PermissionStatus.denied) {
      log('Location Denied');
      // showPermissionDeniedDialog();
    } else if (result == PermissionStatus.permanentlyDenied) {
      log('Location Denied Forever');
      // showPermissionDeniedDialog();
    } else if (result == PermissionStatus.granted) {
      return true;
    }
    return false;
  }

  Future<void> checkNotiPermission() async {
    var permission = Permission.notification;
    var result = await permissionService.checkPermissionStatus(permission);
    if (result == PermissionStatus.granted) {
      log('Notification Permission Granted');
      await schedulePrayerNotifications();
    }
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
    _saveTimezone(isManual, timezone);
    final prayerTimesCtlr = Get.find<PrayerTimesController>();
    final calendarCtlr = Get.find<CalendarController>();
    await prayerTimesCtlr.fetchCurrentYearPrayerTimes(true);
    await calendarCtlr.fetchByYear();
    schedulePrayerNotifications();
  }

  Future<void> _saveTimezone(bool isManual, String? newTimezone) async {
    if (isManual && newTimezone != null) {
      sl<TimezoneHelper>().saveTimezone(newTimezone);
    } else {
      tz.initializeTimeZones();
      final timezone = await FlutterTimezone.getLocalTimezone();
      sl<TimezoneHelper>().saveTimezone(timezone);
    }
  }
}
