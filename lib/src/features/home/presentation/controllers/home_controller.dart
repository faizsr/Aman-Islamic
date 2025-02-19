import 'dart:developer';

import 'package:aman_mobile/src/features/home/data/models/location_model.dart';
import 'package:aman_mobile/src/features/home/domain/usecases/get_location_usecase.dart';
import 'package:aman_mobile/src/features/home/domain/usecases/save_location_usecase.dart';
import 'package:get/get.dart';
import 'package:geolocator/geolocator.dart';

class HomeController extends GetxController {
  final GetLocationUsecase getLocationUsecase;
  final SaveLocationUsecase saveLocationUsecase;

  HomeController({
    required this.getLocationUsecase,
    required this.saveLocationUsecase,
  });

  RxDouble longitude = 0.0.obs;
  RxDouble latitude = 0.0.obs;
  Rx<LocationModel?> location = LocationModel().obs;

  @override
  void onInit() async {
    _getLocation();
    super.onInit();
  }

  Future<void> getCurrentLocation() async {
    final LocationSettings locationSettings = LocationSettings(
      accuracy: LocationAccuracy.high,
      distanceFilter: 100,
    );

    LocationPermission permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) {
        // Show Toast
      }
    } else if (permission == LocationPermission.deniedForever) {
      // Show toast
    }
    bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (serviceEnabled) {
      Position position = await Geolocator.getCurrentPosition(
        locationSettings: locationSettings,
      );
      longitude.value = position.longitude;
      latitude.value = position.latitude;
      await _saveLocation();
    }
  }

  Future<void> _saveLocation() async {
    await saveLocationUsecase.call(longitude.value, latitude.value);
  }

  Future<void> _getLocation() async {
    final result = await getLocationUsecase.call();
    if (result != null) {
      location.value = result;
      log('Location: ${location.value!.toJson()}');
    } else {
      await getCurrentLocation();
      _getLocation();
    }
  }
}
