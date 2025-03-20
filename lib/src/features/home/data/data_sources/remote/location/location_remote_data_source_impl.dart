import 'dart:developer';

import 'package:aman_mobile/src/core/network/api_constants.dart';
import 'package:aman_mobile/src/features/home/data/data_sources/remote/location/location_remote_data_source.dart';
import 'package:aman_mobile/src/features/home/data/models/location_model.dart';
import 'package:dio/dio.dart';

class LocationRemoteDataSourceImpl implements LocationRemoteDataSource {
  final dio = Dio();

  @override
  Future<LocationModel?> getLocation(double longitude, double latitude) async {
    final baseUrl = ApiConstants.mapboxBaseUrl;

    try {
      final url = '$baseUrl/search/geocode/v6/reverse';
      final response = await dio.get(
        url,
        queryParameters: {
          'longitude': longitude,
          'latitude': latitude,
          'access_token': ApiConstants.mapboxApiKey,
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

  @override
  Future<List<LocationModel>?> searchLocation(String query,
      [double? latitude, double? longitude]) async {
    final baseUrl = ApiConstants.mapboxBaseUrl;
    final queryParams = {
      'q': query,
      'access_token': ApiConstants.mapboxApiKey,
    };
    if (latitude != null && longitude != null) {
      queryParams.addAll({'proximity': '$longitude,$latitude'});
    }

    try {
      final url = '$baseUrl/search/geocode/v6/forward';
      final response = await dio.get(url, queryParameters: queryParams);

      if (response.statusCode == 200) {
        final data = response.data['features'] as List;
        final list = data.map((e) => LocationModel.fromJson(e)).toList();
        return list;
      }
    } catch (e) {
      log('Error in fetching location: $e');
    }
    return null;
  }

  @override
  Future<String?> getTimezone(double longitude, double latitude) async {
    final baseUrl = ApiConstants.mapboxBaseUrl;
    final tileId = ApiConstants.mapboxTileId;

    try {
      final url = '$baseUrl/v4/$tileId/tilequery/$longitude,$latitude.json';
      final response = await dio.get(
        url,
        queryParameters: {
          'access_token': ApiConstants.mapboxApiKey,
        },
      );

      if (response.statusCode == 200) {
        final data = response.data['features'][0];
        final timezone = data['properties']['tz_name1st'];
        log('Timezone API latitude: $latitude, longitude: $longitude');
        log('Timezone Name From API: $timezone');
        return timezone;
      }
    } catch (e) {
      log('Error in fetching location: $e');
    }
    return null;
  }
}
