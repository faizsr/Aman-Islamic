import 'dart:developer';

import 'package:aman_mobile/src/core/network/api_constants.dart';
import 'package:aman_mobile/src/features/qibla_finder/data/data_sources/remote/qibla_remote_data_source.dart';
import 'package:dio/dio.dart';

class QiblaRemoteDataSourceImpl implements QiblaRemoteDataSource {
  final dio = Dio();

  @override
  Future<double?> getQibla(double longitude, double latitude) async {
    final url = '${ApiConstants.qiblaBaseUrl}/$latitude/$longitude';

    try {
      final response = await dio.get(url);
      if (response.statusCode == 200) {
        final direction = response.data['data']['direction'];
        return direction;
      }
    } catch (e) {
      log('Error in getting qibla direction: $e');
    }
    return null;
  }
}
