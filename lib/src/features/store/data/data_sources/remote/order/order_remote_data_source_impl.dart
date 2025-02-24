import 'dart:developer';

import 'package:aman_mobile/src/core/network/network_constants.dart';
import 'package:aman_mobile/src/core/network/network_response_constants.dart';
import 'package:aman_mobile/src/features/auth/data/data_sources/local/auth_local_data_source.dart';
import 'package:aman_mobile/src/features/store/data/data_sources/remote/order/order_remote_data_source.dart';
import 'package:aman_mobile/src/features/store/data/models/address_model.dart';
import 'package:dio/dio.dart';

class OrderRemoteDataSourceImpl implements OrderRemoteDataSource {
  final AuthLocalDataSource authLocalDataSource;

  OrderRemoteDataSourceImpl({required this.authLocalDataSource});

  final dio = Dio();
  final baseUrl = NetworkConstants.baseUrl;
  final address = '/address';
  final order = '/order';

  @override
  Future<List<AddressModel>> fetchAllAddress() async {
    final url = '$baseUrl$address';
    final token = await authLocalDataSource.getAccessToken();
    final refreshToken = await authLocalDataSource.getRefreshToken();
    final headers = {
      'Authorization': 'Bearer $token',
      'refreshToken': 'Bearer $refreshToken'
    };
    log('Called');

    try {
      final response = await dio.get(
        url,
        options: Options(headers: headers),
      );

      if (response.statusCode == 200) {
        final data = response.data['data'] as List;
        final addressList = data.map((e) => AddressModel.fromJson(e)).toList();
        log('Address Length: ${addressList.length}');
        return addressList;
      }
    } on DioException catch (e) {
      log('Dio Exception on address fetching: $e');
    } catch (e) {
      log('Exception on address fetching: $e');
    }
    return [];
  }

  @override
  Future<ResponseTypeStatus> saveAnOrder(
      String addressId, String paymentMethod) async {
    final url = '$baseUrl$order';
    final token = await authLocalDataSource.getAccessToken();
    final refreshToken = await authLocalDataSource.getRefreshToken();
    final headers = {
      'Authorization': 'Bearer $token',
      'refreshToken': 'Bearer $refreshToken'
    };

    final data = {
      'addressId': addressId,
      'paymentMethod': paymentMethod,
      'deliveryCharge': 0,
    };

    try {
      final response = await dio.post(
        url,
        data: data,
        options: Options(headers: headers),
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
        final data = response.data['data'];
        log('Order saved successfully: $data');
        return ResponseTypeStatus.success;
      }
    } on DioException catch (e) {
      log('Dio exception on saving order: ${e.response?.data}');
    } catch (e) {
      log('Exception on saving order: $e');
    }
    return ResponseTypeStatus.error;
  }
}
