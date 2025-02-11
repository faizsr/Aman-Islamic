import 'dart:developer';

import 'package:aman_mobile/src/core/network/network_constants.dart';
import 'package:aman_mobile/src/features/calender/data/data_sources/remote/calender_data_source.dart';
import 'package:aman_mobile/src/features/calender/data/models/calender_day_model.dart';
import 'package:dio/dio.dart';

class CalenderDataSourceImpl implements CalenderDataSource {
  @override
  Future<CalenderModel?> fetchByYear() async {
    final dio = Dio();

    CalenderModel? calenderModel;

    try {
      final response = await dio.get(
        '${NetworkConstants.calenderBaseUrl}/2025',
        queryParameters: {
          'city': 'Perinthalmanna',
          'state': 'Kerala',
          'country': 'IN',
          'method': 3,
          'shafaq': 'general',
          'calendarMethod': 'UAQ',
        },
      );

      log(DateTime.now().toString());

      if (response.statusCode == 200) {
        calenderModel = CalenderModel.fromJson(response.data['data']);
        return calenderModel;
      }
    } catch (e) {
      log('Error in fetching calender: $e');
    }
    return null;
  }
}
