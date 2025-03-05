import 'dart:developer';

import 'package:aman_mobile/src/core/network/network_constants.dart';
import 'package:aman_mobile/src/features/calender/data/models/calender_day_model.dart';
import 'package:aman_mobile/src/features/home/data/models/location_model.dart';
import 'package:dio/dio.dart';
import 'package:hive_ce/hive.dart';

class ApiService {
  static Future<DailyPrayer?> fetchTodaysPrayerTimes() async {
    final dio = Dio();
    final now = DateTime.now();
    final date = '${now.day}-${now.month}-${now.year}';
    final url = '${NetworkConstants.timingsBaseUrl}/$date';
    LocationModel? location;

    try {
      final isBoxOpen = Hive.isBoxOpen('location');
      if (isBoxOpen) {
        var locationBox = Hive.lazyBox<LocationModel>('location');
        location = await locationBox.get('data');
      }
      final queryParams = {
        // 'country': location?.countryCode ?? 'IN',
        // 'state': location?.region ?? 'Kerala',
        // 'city': location?.place ?? 'Perinthalmanna',
        'latitude': location?.latitude ?? '9.9312',
        'longitude': location?.longitude ?? '76.2673',
        "method": 3,
        "shafaq": "general",
      };
      final response = await dio.get(url, queryParameters: queryParams);

      if (response.statusCode == 200) {
        final data = response.data['data'];
        final dailyPrayer = DailyPrayer.fromJson(data);
        return dailyPrayer;
      }
    } catch (e) {
      log('Error in prayer daily API call: $e');
    }
    return null;
  }
}
