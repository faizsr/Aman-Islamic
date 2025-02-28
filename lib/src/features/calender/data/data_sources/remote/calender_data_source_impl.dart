import 'dart:developer';

import 'package:aman_mobile/src/core/network/network_constants.dart';
import 'package:aman_mobile/src/features/auth/data/data_sources/local/auth_local_data_source.dart';
import 'package:aman_mobile/src/features/calender/data/data_sources/remote/calender_data_source.dart';
import 'package:aman_mobile/src/features/calender/data/models/calender_day_model.dart';
import 'package:aman_mobile/src/features/home/data/models/location_model.dart';
import 'package:dio/dio.dart';
import 'package:hive_ce/hive.dart';

class CalenderDataSourceImpl implements CalenderDataSource {
  final AuthLocalDataSource authLocalDataSource;

  CalenderDataSourceImpl({required this.authLocalDataSource});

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
          // 'country': location?.countryCode ?? 'IN',
          // 'state': location?.region ?? 'Kerala',
          // 'city': location?.place ?? 'Perinthalmanna',
          'latitude': location?.latitude ?? '9.9312',
          'longitude': location?.longitude ?? '76.2673',
          'method': 3,
          'shafaq': 'general',
          'calendarMethod': 'UAQ',
        },
      );

      if (response.statusCode == 200) {
        log('Api calling');
        calenderModel = CalenderModel.fromJson(response.data['data']);
        final accessToken = response.data['accessToken'];
        final refreshToken = response.data['refreshToken'];
        if (accessToken != null && refreshToken != null) {
          await authLocalDataSource.saveAccessToken(accessToken);
          await authLocalDataSource.saveRefreshToken(refreshToken);
        }
        return calenderModel;
      }
    } catch (e) {
      log('Error in fetching calender: $e');
    }
    return null;
  }
}
