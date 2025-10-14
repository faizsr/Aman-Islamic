import 'dart:developer';

import 'package:aman_mobile/src/core/network/api_constants.dart';
import 'package:aman_mobile/src/core/network/network_response_constants.dart';
import 'package:aman_mobile/src/features/auth/data/data_sources/local/auth_local_data_source.dart';
import 'package:aman_mobile/src/features/store/data/data_sources/remote/order/order_remote_data_source.dart';
import 'package:aman_mobile/src/features/store/data/models/address_model.dart';
import 'package:aman_mobile/src/features/store/data/models/order_model.dart';
import 'package:dio/dio.dart';

class OrderRemoteDataSourceImpl implements OrderRemoteDataSource {
  final AuthLocalDataSource authLocalDataSource;

  OrderRemoteDataSourceImpl({required this.authLocalDataSource});

  final dio = Dio();
  final baseUrl = ApiConstants.baseUrl;
  final address = '/address';
  final order = '/order';
  final orders = '/orders';

  @override
  Future<List<AddressModel>> fetchAllAddress() async {
    final url = '$baseUrl$address';
    final token = await authLocalDataSource.getAccessToken();
    final refreshToken = await authLocalDataSource.getRefreshToken();
    final headers = {
      'Authorization': 'Bearer $token',
      'refreshToken': 'Bearer $refreshToken',
    };
    log('Called');

    try {
      final response = await dio.get(url, options: Options(headers: headers));

      if (response.statusCode == 200) {
        final data = response.data['data'] as List;
        final addressList = data.map((e) => AddressModel.fromJson(e)).toList();
        _saveToken(response);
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
    String addressId,
    String paymentMethod,
  ) async {
    final url = '$baseUrl$order';
    final token = await authLocalDataSource.getAccessToken();
    final refreshToken = await authLocalDataSource.getRefreshToken();
    final headers = {
      'Authorization': 'Bearer $token',
      'refreshToken': 'Bearer $refreshToken',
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
        _saveToken(response);
        return ResponseTypeStatus.success;
      }
    } on DioException catch (e) {
      log('Dio exception on saving order: ${e.response?.data}');
    } catch (e) {
      log('Exception on saving order: $e');
    }
    return ResponseTypeStatus.error;
  }

  @override
  Future<List<OrderModel>> fetchAllOrders() async {
    final url = '$baseUrl$orders?limit=20';
    final token = await authLocalDataSource.getAccessToken();
    final refreshToken = await authLocalDataSource.getRefreshToken();
    final headers = {
      'Authorization': 'Bearer $token',
      'refreshToken': 'Bearer $refreshToken',
    };

    try {
      final response = await dio.get(url, options: Options(headers: headers));

      if (response.statusCode == 200 || response.statusCode == 201) {
        if (response.data['message'] != 'No orders found') {
          final data = response.data['data'] as List;
          final orders = data.map((e) => OrderModel.fromJson(e)).toList();
          _saveToken(response);
          log('Orders Fetched Successfully: ${orders.length}');
          return orders;
        }
      }
    } on DioException catch (e) {
      log(
        'Dio exception on fetching all orders: ${e.response?.statusCode} ${e.response?.data}',
      );
    } catch (e) {
      log('Exception on fetching all orders: $e');
    }
    return [];
  }

  @override
  Future<OrderModel?> fetchOrderById(String orderId) async {
    final url = '$baseUrl$order/$orderId';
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
        final order = OrderModel.fromJson(data);
        _saveToken(response);
        return order;
      }
    } on DioException catch (e) {
      log(
        'Dio exception on getting order by id: ${e.response?.statusCode} ${e.response?.data}',
      );
    } catch (e) {
      log('Exception on getting order by id: $e');
    }
    return null;
  }

  @override
  Future<OrderModel?> cancelOrder(String orderId, String reason) async {
    final url = '$baseUrl$order/$orderId';

    final token = await authLocalDataSource.getAccessToken();
    final refreshToken = await authLocalDataSource.getRefreshToken();
    final headers = {
      'Authorization': 'Bearer $token',
      'refreshToken': 'Bearer $refreshToken',
    };
    final data = {'reason': reason};

    try {
      final response = await dio.delete(
        url,
        data: data,
        options: Options(headers: headers),
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
        log('Order Cancelled Successfully: ${response.statusCode}');
        final data = response.data['data'];
        final updatedOrder = OrderModel.fromJson(data);
        _saveToken(response);
        return updatedOrder;
      }
    } on DioException catch (e) {
      log(
        'Dio exception in fetching order ${e.response?.statusCode} ${e.response?.data}',
      );
    } catch (e) {
      log('Exception in fetching order $e');
    }
    return null;
  }

  Future<void> _saveToken(Response response) async {
    final accessToken = response.data['accessToken'];
    final refreshToken = response.data['refreshToken'];
    if (accessToken != null && refreshToken != null) {
      await authLocalDataSource.saveAccessToken(accessToken);
      await authLocalDataSource.saveRefreshToken(refreshToken);
    }
  }

  @override
  Future<AddressModel?> addAddress(AddressModel addressModel) async {
    final url = '$baseUrl$address';
    final token = await authLocalDataSource.getAccessToken();
    final refreshToken = await authLocalDataSource.getRefreshToken();
    final headers = {
      'Authorization': 'Bearer $token',
      'refreshToken': 'Bearer $refreshToken',
    };

    final body = {
      "name": addressModel.name,
      "address": addressModel.address,
      "pin": addressModel.pin,
      "phone": addressModel.phone,
    };

    log('Body: $url $body');

    try {
      final response = await dio.post(
        url,
        data: body,
        options: Options(headers: headers),
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
        final data = response.data['data'];
        log('Address added: $data');
        final address = AddressModel.fromJson(data);
        _saveToken(response);
        return address;
      }
    } on DioException catch (e) {
      log(
        'Dio exception on adding address: ${e.response?.statusCode} ${e.response?.data}',
      );
    } catch (e) {
      log('Exception on adding address: $e');
    }
    return null;
  }
}
