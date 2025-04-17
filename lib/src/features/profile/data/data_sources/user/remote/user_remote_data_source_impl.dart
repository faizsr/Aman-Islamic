import 'dart:developer';

import 'package:aman_mobile/src/core/network/api_constants.dart';
import 'package:aman_mobile/src/features/auth/data/data_sources/local/auth_local_data_source.dart';
import 'package:aman_mobile/src/features/profile/data/data_sources/user/remote/user_remote_data_source.dart';
import 'package:aman_mobile/src/features/profile/data/models/reward_model.dart';
import 'package:dio/dio.dart';

class UserRemoteDataSourceImpl implements UserRemoteDataSource {
  final AuthLocalDataSource authLocalDataSource;

  UserRemoteDataSourceImpl({required this.authLocalDataSource});

  final dio = Dio();
  final baseUrl = ApiConstants.baseUrl;
  final rewards = '/rewards';

  @override
  Future<RewardModel?> fetchRewards() async {
    final url = '$baseUrl$rewards';
    final token = await authLocalDataSource.getAccessToken();
    final refreshToken = await authLocalDataSource.getRefreshToken();
    final headers = {
      'Authorization': 'Bearer $token',
      'refreshToken': 'Bearer $refreshToken',
    };

    try {
      final response = await dio.get(url, options: Options(headers: headers));
      if (response.statusCode == 200 || response.statusCode == 201) {
        final data = response.data['data'];
        final reward = RewardModel.fromJson(data);
        final accessToken = response.data['accessToken'];
        final refreshToken = response.data['refreshToken'];
        if (accessToken != null && refreshToken != null) {
          await authLocalDataSource.saveAccessToken(accessToken);
          await authLocalDataSource.saveRefreshToken(refreshToken);
        }
        log('Fetched Rewards Successfully: $headers');
        return reward;
      }
    } on DioException catch (e) {
      log('Dio exception on getting reward data: $e');
    } catch (e) {
      log('Exception on getting reward data: $e');
    }
    return null;
  }
}
