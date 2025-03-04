import 'dart:async';
import 'dart:developer';

import 'package:aman_mobile/src/core/services/permission_service.dart';
import 'package:aman_mobile/src/features/home/data/models/location_model.dart';
import 'package:aman_mobile/src/features/home/domain/usecases/get_location_usecase.dart';
import 'package:aman_mobile/src/features/home/domain/usecases/save_location_usecase.dart';
import 'package:dio/dio.dart';
import 'package:flutter_timezone/flutter_timezone.dart';
import 'package:get/get.dart';
import 'package:geolocator/geolocator.dart';
import 'package:permission_handler/permission_handler.dart';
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
  RxString currentTimezone = RxString('');

  @override
  void onInit() async {
    await getCurrentTimezone();
    await requestPermissions();
    await _initializeLocation();
    super.onInit();
  }

  @override
  void onClose() {
    _positionStreamSubscription?.cancel();
    super.onClose();
  }

  void callApi() async {
    final dio = Dio();
    final url =
        'https://vpic.nhtsa.dot.gov/api/vehicles/GetMakesForVehicleType/car?format=json';

    try {
      final response = await dio.get(url);
      if (response.statusCode == 200 || response.statusCode == 201) {
        log('Response Data: ${response.statusCode} ${response.data}');
      }
    } on DioException catch (e) {
      log('Dio exception on getting data: ${e.response?.statusCode} ${e.response?.data}');
    } catch (e) {
      log('exception on getting data: $e');
    }
  }

  Future<void> getCurrentTimezone() async {
    tz.initializeTimeZones();
    currentTimezone.value = await FlutterTimezone.getLocalTimezone();
    log('Local Time Zone: $currentTimezone');
  }

  Future<void> _initializeLocation() async {
    // First, try to get cached location
    final cachedLocation = await getLocationUsecase.call();
    if (cachedLocation != null) {
      location.value = cachedLocation;
      longitude.value = cachedLocation.longitude;
      latitude.value = cachedLocation.latitude;

      // Start monitoring for location changes
      _startLocationMonitoring();
    } else {
      // If no cached location, get current location
      await getCurrentLocation();
    }
  }

  Future<void> _startLocationMonitoring() async {
    final isGranted = await checkPermission();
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
      _saveLocation();
    }
  }

  Future<void> requestPermissions() async {
    await permissionService.requestAllPermissions();
  }

  Future<bool> checkPermission() async {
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

  Future<void> getCurrentLocation() async {
    final isGranted = await checkPermission();
    if (isGranted) {
      Position position = await Geolocator.getCurrentPosition(
        locationSettings: LocationSettings(
          accuracy: LocationAccuracy.high,
          distanceFilter: 100,
        ),
      );
      longitude.value = position.longitude;
      latitude.value = position.latitude;
      await _saveLocation();
      _startLocationMonitoring();
    }
  }

  Future<void> _saveLocation() async {
    await saveLocationUsecase.call(longitude.value, latitude.value);
    _initializeLocation();
  }
}
