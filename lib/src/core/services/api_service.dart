import 'dart:developer';

import 'package:aman_mobile/src/core/network/api_constants.dart';
import 'package:aman_mobile/src/features/calendar/data/models/calendar_day_model.dart';
import 'package:aman_mobile/src/features/home/data/models/location_model.dart';
import 'package:dio/dio.dart';
import 'package:hive_ce/hive.dart';
import 'package:intl/intl.dart';

class ApiService {
  static Future<List<DailyPrayer>> fetchTimingsForTwoWeeks() async {
    final dio = Dio();

    // Calculate today's date and date two weeks from now
    final now = DateTime.now();
    final twoWeeksLater = now.add(const Duration(days: 14));

    // Format dates as DD-MM-YYYY for the API
    final dateFormatter = DateFormat('dd-MM-yyyy');
    final startDate = dateFormatter.format(now);
    final endDate = dateFormatter.format(twoWeeksLater);

    // Build the API URL with dynamic dates
    final url = '${ApiConstants.calendarBaseUrl}/from/$startDate/to/$endDate';

    LocationModel? location;

    try {
      final isBoxOpen = Hive.isBoxOpen('location');
      if (isBoxOpen) {
        var locationBox = Hive.lazyBox<LocationModel>('location');
        location = await locationBox.get('data');
      }

      final queryParams = {
        'latitude': location?.latitude ?? '9.9312',
        'longitude': location?.longitude ?? '76.2673',
        "method": 3,
        "shafaq": "general",
      };

      log('Fetching prayer times from $startDate to $endDate');
      final response = await dio.get(url, queryParameters: queryParams);

      if (response.statusCode == 200) {
        final data = response.data['data'] as List;
        final calendar = data.map((e) => DailyPrayer.fromJson(e)).toList();
        log('Successfully fetched ${calendar.length} days of prayer times');
        return calendar;
      } else {
        log('API returned status code: ${response.statusCode}');
      }
    } catch (e) {
      log('Error in fetchTimingsForTwoWeeks: $e');

      // Check for specific network or API errors
      if (e is DioException) {
        log('DioError type: ${e.type}');
        if (e.response != null) {
          log('Error response: ${e.response?.data}');
        }
      }
    }

    log('Returning empty list due to error or empty response');
    return [];
  }
}
