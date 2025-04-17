import 'dart:developer';

import 'package:aman_mobile/src/features/home/domain/usecases/get_location_usecase.dart';
import 'package:aman_mobile/src/features/qibla_finder/domain/usecases/get_qibla_direction_usecase.dart';
import 'package:geolocator/geolocator.dart';
import 'package:get/get.dart';
import 'package:haptic_feedback/haptic_feedback.dart';
import 'package:permission_handler/permission_handler.dart';

class QiblaController extends GetxController {
  final GetQiblaDirectionUsecase getQiblaDirectionUsecase;
  final GetLocationUsecase getLocationUsecase;

  QiblaController({
    required this.getQiblaDirectionUsecase,
    required this.getLocationUsecase,
  });

  RxBool hasPermission = false.obs;
  RxString text = ''.obs;
  RxDouble qiblaDirection = 400.0.obs;
  RxBool isLoading = RxBool(false);

  RxString location = RxString('');
  RxDouble lon = RxDouble(0);
  RxDouble lat = RxDouble(0);

  @override
  void onInit() async {
    isLoading(true);
    await checkPermission();
    await getCurrentLocation();
    isLoading(false);
    super.onInit();
  }

  Future<void> getQiblaDirection() async {
    log('Fetched Latitude And Longitude: ${lat.value} ${lon.value}');
    // log('Passed Latitude And Longitude: $latitude $longitude');
    final value = await getQiblaDirectionUsecase.call(lon.value, lat.value);
    if (value != null) qiblaDirection.value = value;
    log('Qibla Direction: $qiblaDirection $lon $lat');
  }

  double getQiblaAngle(double currentDirection) {
    // Normalize both angles to 0-360 range
    currentDirection = currentDirection % 360;
    if (currentDirection < 0) currentDirection += 360;

    // Calculate the difference
    double angle = (qiblaDirection.value) - currentDirection;

    // Normalize the result to -180 to +180 range
    if (angle > 180) angle -= 360;
    if (angle < -180) angle += 360;

    return angle;
  }

  Future<void> checkPermission() async {
    if (await Permission.locationWhenInUse.serviceStatus.isEnabled) {
      var status = await Permission.locationWhenInUse.status;
      if (status.isGranted) {
        hasPermission.value = true;
      } else {
        var result = await Permission.locationWhenInUse.request();
        hasPermission.value = result.isGranted;
      }
    }
  }

  Future<void> getCurrentLocation() async {
    if (hasPermission.value) {
      Position position = await Geolocator.getCurrentPosition(
        locationSettings: LocationSettings(
          accuracy: LocationAccuracy.high,
          distanceFilter: 100,
        ),
      );
      lat.value = position.latitude;
      lon.value = position.longitude;
      final result = await getLocationUsecase.call(lon.value, lat.value);

      if (result != null &&
          result.place.isNotEmpty &&
          result.district.isNotEmpty) {
        location.value = '${result.place}, ${result.district}';
      } else if (result != null && result.place.isNotEmpty) {
        location.value = result.place;
      } else if (result != null && result.district.isNotEmpty) {
        location.value = result.district;
      } else if (result != null && result.region.isNotEmpty) {
        location.value = result.region;
      } else if (result != null && result.country.isNotEmpty) {
        location.value = result.country;
      }

      if (location.isNotEmpty) {
        await getQiblaDirection();
      }
    }
  }

  String getDirectionText(double angle) {
    final absAngle = angle.abs();
    if (absAngle <= 5) {
      if (absAngle > 4 && absAngle < 6) Haptics.vibrate(HapticsType.light);
      return "You're now facing Mecca";
    } else if (angle > 0) {
      return "Turn right ${absAngle.toInt()}° to face Mecca";
    } else {
      return "Turn left ${absAngle.toInt()}° to face Mecca";
    }
  }
}
