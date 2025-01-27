import 'dart:developer';

import 'package:aman_mobile/src/core/network/network_constants.dart';
import 'package:aman_mobile/src/features/home/data/data_sources/remote/calender_data_source.dart';
import 'package:aman_mobile/src/features/home/data/models/calender_model.dart';
import 'package:dio/dio.dart';

class CalenderDataSourceImpl implements CalenderDataSource {
  @override
  Future<List<CalenderModel>> fetchByYear() async {
    final dio = Dio();

    List<CalenderModel> calenderModel = [];

    try {
      final response = await dio.get(
        '${NetworkConstants.calenderBaseUrl}/2025',
        queryParameters: {
          'latitude': '51.5194682',
          'longitude': '-0.1360365',
          'method': 3,
          'shafaq': 'general',
        },
      );

      if (response.statusCode == 200) {
        for (int i = 1; i <= 12; i++) {
          var data = CalenderModel.fromJson(response.data);
          calenderModel.add(data);
        }
        log('Calender Length: ${calenderModel.length}');
        return calenderModel;
      }
    } catch (e) {
      log('Error in fetching calender: $e');
    }
    return [];
  }
}
