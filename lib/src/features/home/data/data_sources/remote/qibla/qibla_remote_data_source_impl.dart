import 'dart:developer';

import 'package:aman_mobile/src/core/network/network_constants.dart';
import 'package:aman_mobile/src/features/home/data/data_sources/remote/qibla/qibla_remote_data_source.dart';
import 'package:dio/dio.dart';

class QiblaRemoteDataSourceImpl implements QiblaRemoteDataSource {
  final dio = Dio();

  @override
  Future<double?> getQibla(double longitude, double latitude) async {
    final url = '${NetworkConstants.qiblaBaseUrl}/$latitude/$longitude';
    log('Qibla Url: $url');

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
