import 'dart:developer';

import 'package:aman_mobile/src/core/network/network_constants.dart';
import 'package:aman_mobile/src/features/calender/data/data_sources/remote/calender_data_source.dart';
import 'package:aman_mobile/src/features/calender/data/models/calender_day_model.dart';
import 'package:aman_mobile/src/features/home/data/models/location_model.dart';
import 'package:dio/dio.dart';
import 'package:hive_ce/hive.dart';

class CalenderDataSourceImpl implements CalenderDataSource {
  @override
  Future<CalenderModel?> fetchByYear() async {
    final year = DateTime.now().year;
    CalenderModel? calenderModel;
    final dio = Dio();

    try {
      var locationBox = Hive.lazyBox<LocationModel>('location');
      var location = await locationBox.get('data');
      final response = await dio.get(
        '${NetworkConstants.calenderBaseUrl}/$year',
        queryParameters: {
          'country': location?.countryCode ?? 'IN',
          'state': location?.region ?? 'Kerala',
          'city': location?.place ?? 'Perinthalmanna',
          'method': 3,
          'shafaq': 'general',
          'calendarMethod': 'UAQ',
        },
      );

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
