import 'dart:math';

import 'package:aman_mobile/src/features/home/presentation/controllers/home_controller.dart';
import 'package:aman_mobile/src/features/masjid_locator/data/models/mosque_model.dart';
import 'package:aman_mobile/src/features/masjid_locator/domain/usecases/fetch_all_mosques_usecase.dart';
import 'package:aman_mobile/src/features/masjid_locator/domain/usecases/fetch_road_distance_usecase.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:url_launcher/url_launcher.dart';

class MasjidLocatorController extends GetxController {
  final FetchAllMosquesUsecase fetchAllMosquesUsecase;
  final FetchRoadDistanceUsecase fetchRoadDistanceUsecase;

  MasjidLocatorController({
    required this.fetchAllMosquesUsecase,
    required this.fetchRoadDistanceUsecase,
  });

  RxList<MosqueModel> mosques = <MosqueModel>[].obs;
  RxBool isLoading = RxBool(false);
  RxString roadDistance = RxString('');

  void fetchAllMosques(double longitude, double latitude) async {
    isLoading(true);
    final result = await fetchAllMosquesUsecase.call(longitude, latitude);
    if (result.isNotEmpty) mosques.value = result;
    isLoading(false);
  }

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
    var a = sin(dLat / 2) * sin(dLat / 2) +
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

  void openGoogleMaps(MosqueModel mosque) async {
    final lat = mosque.latitude;
    final lon = mosque.longitude;
    final url = 'https://maps.google.com/maps/search/?api=1&query=$lat,$lon';
    try {
      await launchUrl(Uri.parse(url));
    } catch (e) {
      debugPrint('Error in lauching url: $e');
    }
  }

  Future<void> fetchRoadDistance(MosqueModel mosque) async {
    final homeCtlr = Get.find<HomeController>();
    final location = homeCtlr.location.value;
    double lat1 = 0;
    double lon1 = 0;
    double lat2 = mosque.latitude;
    double lon2 = mosque.longitude;
    if (location != null) {
      lat1 = location.latitude;
      lon1 = location.longitude;
    }
    final result = await fetchRoadDistanceUsecase.call(lat1, lon1, lat2, lon2);
    if (result.isNotEmpty) roadDistance.value = result;
  }
}
