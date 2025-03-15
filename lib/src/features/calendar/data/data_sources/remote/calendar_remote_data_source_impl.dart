import 'dart:developer';

import 'package:aman_mobile/src/core/network/api_constants.dart';
import 'package:aman_mobile/src/features/auth/data/data_sources/local/auth_local_data_source.dart';
import 'package:aman_mobile/src/features/calendar/data/data_sources/remote/calendar_remote_data_source.dart';
import 'package:aman_mobile/src/features/calendar/data/models/calendar_day_model.dart';
import 'package:aman_mobile/src/features/home/data/models/location_model.dart';
import 'package:dio/dio.dart';
import 'package:hive_ce/hive.dart';

class CalendarRemoteDataSourceImpl implements CalendarRemoteDataSource {
  final AuthLocalDataSource authLocalDataSource;

  CalendarRemoteDataSourceImpl({required this.authLocalDataSource});

  @override
  Future<CalendarModel?> fetchByYear(String year) async {
    // final year = DateTime.now().year;
    CalendarModel? calendarModel;
    final dio = Dio();

    try {
      var locationBox = Hive.lazyBox<LocationModel>('location');
      var location = await locationBox.get('data');
      final response = await dio.get(
        '${ApiConstants.calendarBaseUrl}/$year',
        queryParameters: {
          // 'country': location?.countryCode ?? 'IN',
          // 'state': location?.region ?? 'Kerala',
          // 'city': location?.place ?? 'Perinthalmanna',
          'latitude': location?.latitude ?? '9.9312',
          'longitude': location?.longitude ?? '76.2673',
          'method': 3,
          'shafaq': 'general',
        },
      );

      if (response.statusCode == 200) {
        calendarModel = CalendarModel.fromJson(response.data['data']);
        final accessToken = response.data['accessToken'];
        final refreshToken = response.data['refreshToken'];
        if (accessToken != null && refreshToken != null) {
          await authLocalDataSource.saveAccessToken(accessToken);
          await authLocalDataSource.saveRefreshToken(refreshToken);
        }
        return calendarModel;
      }
    } catch (e) {
      log('Error in fetching calendar: $e');
    }
    return null;
  }
}
