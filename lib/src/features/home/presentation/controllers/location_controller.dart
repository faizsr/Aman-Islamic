import 'dart:developer';

import 'package:aman_mobile/src/features/home/data/models/location_model.dart';
import 'package:aman_mobile/src/features/home/domain/usecases/get_location_usecase.dart';
import 'package:aman_mobile/src/features/home/domain/usecases/get_timezone_usecase.dart';
import 'package:aman_mobile/src/features/home/domain/usecases/search_location_usecase.dart';
import 'package:aman_mobile/src/features/home/presentation/controllers/home_controller.dart';
import 'package:get/get.dart';

class LocationController extends GetxController {
  final SearchLocationUsecase searchLocationUsecase;
  final GetLocationUsecase getLocationUsecase;
  final GetTimezoneUsecase getTimezoneUsecase;

  LocationController({
    required this.searchLocationUsecase,
    required this.getLocationUsecase,
    required this.getTimezoneUsecase,
  });

  RxList<LocationModel> searchResults = <LocationModel>[].obs;

  RxString sQuery = RxString('');
  RxBool isLoading = RxBool(false);

  Future<void> search(String query) async {
    sQuery(query);
    double? latitude;
    double? longitude;
    final location = await getLocationUsecase.call();
    if (location != null) {
      latitude = location.latitude;
      longitude = location.longitude;
    }
    final result = await searchLocationUsecase.call(query, latitude, longitude);
    if (result != null && result.isNotEmpty) searchResults.value = result;
  }

  Future<void> getTimezone(double latitude, double longitude) async {
    isLoading(true);
    final timezone = await getTimezoneUsecase.call(longitude, latitude);
    if (timezone != null) {
      log('From here location controller');
      final homeCtlr = Get.find<HomeController>();
      await homeCtlr.saveLocation(
        isManual: true,
        timezone: timezone,
        lat: latitude,
        lon: longitude,
      );
    }
    isLoading(false);
  }

  Future<void> getCurrent() async {
    isLoading(true);
    final homeCtlr = Get.find<HomeController>();
    await homeCtlr.getCurrentLocation();
    isLoading(false);
  }
}
