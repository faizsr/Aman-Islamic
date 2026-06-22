import 'dart:math';

import 'package:aman_mobile/src/features/home/presentation/controllers/home_controller.dart';
import 'package:get/get.dart';

String calculateDistance(double lat2, double lon2) {
  final homeCtlr = Get.find<HomeController>();
  final location = homeCtlr.location.value;
  double lat1 = 0;
  double lon1 = 0;
  if (location != null) {
    lat1 = location.latitude;
    lon1 = location.longitude;
  }
  const R = 6378; // Radius of the earth in km

  var dLat = _toRadians(lat2 - lat1);
  var dLon = _toRadians(lon2 - lon1);
  var a =
      sin(dLat / 2) * sin(dLat / 2) +
      cos(_toRadians(lat1)) *
          cos(_toRadians(lat2)) *
          sin(dLon / 2) *
          sin(dLon / 2);
  var c = 2 * atan2(sqrt(a), sqrt(1 - a));
  var d = R * c;
  return d.toStringAsFixed(2);
}

double _toRadians(double degrees) {
  return degrees * pi / 180;
}
