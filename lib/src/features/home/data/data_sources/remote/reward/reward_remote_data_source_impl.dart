import 'dart:developer';

import 'package:aman_mobile/src/core/network/network_constants.dart';
import 'package:aman_mobile/src/core/network/socket_client.dart';
import 'package:aman_mobile/src/features/auth/data/data_sources/local/auth_local_data_source.dart';
import 'package:aman_mobile/src/features/home/data/data_sources/remote/reward/reward_remote_data_source.dart';
import 'package:aman_mobile/src/features/home/data/models/reward_calendar_model.dart';
import 'package:aman_mobile/src/features/profile/data/models/reward_model.dart';
import 'package:dio/dio.dart';

class RewardRemoteDataSourceImpl implements RewardRemoteDataSource {
  final SocketClient socketClient = SocketClient();
  final AuthLocalDataSource authLocalDataSource;

  RewardRemoteDataSourceImpl({required this.authLocalDataSource});

  final dio = Dio();
  final baseUrl = NetworkConstants.baseUrl;
  final calendar = '/calendar';
  final rewards = '/rewards';

  @override
  Future<RewardCalendarModel?> addToCalender(
      Map<String, dynamic> requestData) async {
    final url = '$baseUrl$calendar';
    final token = await authLocalDataSource.getAccessToken();
    final refreshToken = await authLocalDataSource.getRefreshToken();
    final headers = {
      'Authorization': 'Bearer $token',
      'refreshToken': 'Bearer $refreshToken',
    };

    try {
      final response = await dio.post(
        url,
        data: requestData,
        options: Options(headers: headers),
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
        final data = response.data['data'];
        log('Calender Added Successfully $data');
        final responseCalender = RewardCalendarModel.fromJson(data);
        final accessToken = response.data['accessToken'];
        final refreshToken = response.data['refreshToken'];
        if (accessToken != null && refreshToken != null) {
          await authLocalDataSource.saveAccessToken(accessToken);
          await authLocalDataSource.saveRefreshToken(refreshToken);
        }
        return responseCalender;
      }
    } on DioException catch (e) {
      log('Dio exception on adding to calender: ${e.response?.statusCode} ${e.response?.data}');
    } catch (e) {
      log('Exception on adding to calender: $e');
    }
    return null;
  }

  @override
  Future<List<RewardCalendarModel>> getCalender(DateTime startDate) async {
    final url = '$baseUrl$calendar';
    final query = {'startDate': startDate.toIso8601String()};
    final token = await authLocalDataSource.getAccessToken();
    final refreshToken = await authLocalDataSource.getRefreshToken();
    final headers = {
      'Authorization': 'Bearer $token',
      'refreshToken': 'Bearer $refreshToken',
    };

    try {
      final response = await dio.get(
        url,
        queryParameters: query,
        options: Options(headers: headers),
      );
      if (response.statusCode == 200 || response.statusCode == 201) {
        final data = response.data['data'] as List;
        final calendars =
            data.map((e) => RewardCalendarModel.fromJson(e)).toList();
        final accessToken = response.data['accessToken'];
        final refreshToken = response.data['refreshToken'];
        if (accessToken != null && refreshToken != null) {
          await authLocalDataSource.saveAccessToken(accessToken);
          await authLocalDataSource.saveRefreshToken(refreshToken);
        }
        return calendars;
      }
    } on DioException catch (e) {
      log('Dio exception on getting calendar: ${e.response?.statusCode} ${e.response?.data}');
    } catch (e) {
      log('Exception on getting calendar: $e');
    }
    return [];
  }

  @override
  Future<RewardModel?> getRewardHistory(int year, int month) async {
    final url = '$baseUrl$rewards';
    final query = {'year': '$year', 'month': '$month'};
    final token = await authLocalDataSource.getAccessToken();
    final refreshToken = await authLocalDataSource.getRefreshToken();
    final headers = {
      'Authorization': 'Bearer $token',
      'refreshToken': 'Bearer $refreshToken',
    };

    try {
      final response = await dio.get(
        url,
        queryParameters: query,
        options: Options(headers: headers),
      );
      if (response.statusCode == 200 || response.statusCode == 201) {
        log('Fetched reward history; ${response.statusCode}');
        final data = response.data['data'];
        final reward = RewardModel.fromJson(data);
        final accessToken = response.data['accessToken'];
        final refreshToken = response.data['refreshToken'];
        if (accessToken != null && refreshToken != null) {
          await authLocalDataSource.saveAccessToken(accessToken);
          await authLocalDataSource.saveRefreshToken(refreshToken);
        }
        return reward;
      }
    } on DioException catch (e) {
      log('Dio exception on getting reward: ${e.response?.statusCode} ${e.response?.data}');
    } catch (e) {
      log('Exception on getting reward: $e');
    }
    return null;
  }

  @override
  Future<void> connectRewardSocket() async {
    final accessToken = await authLocalDataSource.getAccessToken();
    log('Fetched token: $accessToken');
    await socketClient.connect(accessToken);
  }

  @override
  Future<void> disconnectRewardSocket() async {
    await socketClient.disconnect();
  }

  @override
  Stream get totalPointsStream => socketClient.pointsUpdateStream;

  @override
  bool get isSocketConnected => socketClient.isConnected;
}
