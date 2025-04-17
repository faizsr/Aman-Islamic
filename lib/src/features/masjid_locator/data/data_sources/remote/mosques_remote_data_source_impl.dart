import 'dart:developer';

import 'package:aman_mobile/src/core/network/api_constants.dart';
import 'package:aman_mobile/src/features/masjid_locator/data/data_sources/remote/mosques_remote_data_source.dart';
import 'package:aman_mobile/src/features/masjid_locator/data/models/mosque_model.dart';
import 'package:dio/dio.dart';

class MosquesRemoteDataSourceImpl implements MosquesRemoteDataSource {
  final dio = Dio();

  @override
  Future<List<MosqueModel>> fetchAllMosques(
    double longitude,
    double latitude,
  ) async {
    final url =
        '${ApiConstants.mapboxBaseUrl}/search/searchbox/v1/category/mosque';

    try {
      final response = await dio.get(
        url,
        queryParameters: {
          'limit': 25,
          'proximity': '$longitude,$latitude',
          'access_token': ApiConstants.mapboxApiKey,
        },
      );

      if (response.statusCode == 200) {
        final data = response.data['features'] as List;
        final mosques = data.map((e) => MosqueModel.fromJson(e)).toList();
        log('Mosques Length: ${mosques.length} $longitude $latitude');
        return mosques;
      }
    } catch (e) {
      log('Error in fetching mosques: $e');
    }
    return [];
  }

  @override
  Future<String> fetchRoadDistance(
      double lat1, double lon1, double lat2, double lon2) async {
    final url =
        '${ApiConstants.mapboxBaseUrl}/directions/v5/mapbox/driving-traffic/$lon1,$lat1;$lon2,$lat2';

    try {
      final response = await dio.get(
        url,
        queryParameters: {
          'access_token': ApiConstants.mapboxApiKey,
        },
      );

      if (response.statusCode == 200) {
        final routes = response.data['routes'] as List;
        final totalMeter = routes[0]['distance'] as double;
        final distance = totalMeter / 1000;
        return distance.toStringAsFixed(2);
      }
    } catch (e) {
      log('Error in fetching mosques: $e');
    }
    return '';
  }
}
