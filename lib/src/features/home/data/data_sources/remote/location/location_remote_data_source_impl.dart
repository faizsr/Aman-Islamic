import 'dart:developer';

import 'package:aman_mobile/src/core/network/network_constants.dart';
import 'package:aman_mobile/src/features/home/data/data_sources/remote/location/location_remote_data_source.dart';
import 'package:aman_mobile/src/features/home/data/models/location_model.dart';
import 'package:dio/dio.dart';

class LocationRemoteDataSourceImpl implements LocationRemoteDataSource {
  @override
  Future<LocationModel?> getLocation(double longitude, double latitude) async {
    final dio = Dio();
    final baseUrl = NetworkConstants.mapboxBaseUrl;

    try {
      final url = '$baseUrl/search/geocode/v6/reverse';
      final response = await dio.get(
        url,
        queryParameters: {
          'longitude': longitude,
          'latitude': latitude,
          'access_token': NetworkConstants.mapboxApiKey,
        },
      );

      if (response.statusCode == 200) {
        final data = response.data['features'][0];
        log('Location API latitude: $latitude, longitude: $longitude');
        log('Location Data From API: ${data['properties']['context']['region']}');
        final location = LocationModel.fromJson(data);
        log('Dart Model: ${location.place} ${location.district}');
        location.latitude = latitude;
        location.longitude = longitude;
        return location;
      }
    } catch (e) {
      log('Error in fetching location: $e');
    }
    return null;
  }
}
