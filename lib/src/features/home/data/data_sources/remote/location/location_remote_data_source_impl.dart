import 'dart:developer';

import 'package:aman_mobile/src/core/network/api_constants.dart';
import 'package:aman_mobile/src/features/home/data/data_sources/remote/location/location_remote_data_source.dart';
import 'package:aman_mobile/src/features/home/data/models/location_model.dart';
import 'package:aman_mobile/src/features/masjid_locator/data/models/mosque_model.dart';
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
        location.latitude = latitude;
        location.longitude = longitude;
        return location;
      }
    } on DioException catch (e) {
      // Handing validation issue
      if (e.response?.statusCode == 401) {
        return LocationModel(
          latitude: latitude,
          longitude: longitude,
          place: 'Unknown',
          country: 'Unknown',
        );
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
        log('Query 1: $query');
        final data = response.data['features'] as List;
        final list = data.map((e) => LocationModel.fromJson(e)).toList();
        return list;
      }
    } catch (e) {
      log('Error in location search: $e');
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
      log('Error in getting timezone: $e');
    }
    return null;
  }

  @override
  Future<MosqueModel?> fetchNearestMosque(
      double longitude, double latitude) async {
    final url =
        '${ApiConstants.mapboxBaseUrl}/search/searchbox/v1/category/mosque';

    try {
      final response = await dio.get(
        url,
        queryParameters: {
          'limit': 1,
          'proximity': '$longitude,$latitude',
          'access_token': ApiConstants.mapboxApiKey,
        },
      );

      if (response.statusCode == 200) {
        final data = response.data['features'] as List;
        final mosques = data.map((e) => MosqueModel.fromJson(e)).toList();
        log('Mosques Length: ${mosques.length}');
        return mosques[0];
      }
    } catch (e) {
      log('Error in fetching mosques: $e');
    }
    return null;
  }
}
