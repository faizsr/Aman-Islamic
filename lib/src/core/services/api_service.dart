import 'dart:developer';

import 'package:aman_mobile/src/core/network/network_constants.dart';
import 'package:aman_mobile/src/features/calender/data/models/calender_day_model.dart';
import 'package:dio/dio.dart';

class ApiService {
  static Future<DailyPrayer?> fetchTodaysPrayerTimes() async {
    final now = DateTime.now();
    final date = '${now.day}-${now.month}-${now.year}';
    final dio = Dio();

    try {
      final response = await dio.get(
        '${NetworkConstants.timingsBaseUrl}/$date',
        queryParameters: {
          "country": "IN",
          "state": "Kerala",
          "city": "Perinthalmanna",
          "method": 3,
          "shafaq": "general",
        },
      );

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
