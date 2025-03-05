import 'dart:developer';

import 'package:aman_mobile/src/core/network/network_constants.dart';
import 'package:aman_mobile/src/core/network/network_response_constants.dart';
import 'package:aman_mobile/src/features/auth/data/data_sources/local/auth_local_data_source.dart';
import 'package:aman_mobile/src/features/store/data/data_sources/remote/cart/cart_remote_data_source.dart';
import 'package:aman_mobile/src/features/store/data/models/cart_model.dart';
import 'package:dio/dio.dart';

class CartRemoteDataSourceImpl implements CartRemoteDataSource {
  final AuthLocalDataSource authLocalDataSource;

  CartRemoteDataSourceImpl({required this.authLocalDataSource});

  final dio = Dio();
  final baseUrl = NetworkConstants.baseUrl;
  final cart = '/cart';
  final checkout = '/cart-checkout';

  @override
  Future<CartResponseModel> addtoCart(String productId) async {
    final url = '$baseUrl$cart';
    final body = {'productId': productId};

    final token = await authLocalDataSource.getAccessToken();
    final refreshToken = await authLocalDataSource.getRefreshToken();

    final headers = {
      'Authorization': 'Bearer $token',
      'refreshToken': 'Bearer $refreshToken'
    };

    try {
      final response = await dio.post(
        url,
        data: body,
        options: Options(headers: headers),
      );

      if (response.statusCode == 200) {
        log('Success: ${response.data}');
        _saveToken(response);
        final data = response.data['data'];
        final id = data['productId'];
        return CartResponseModel(
          data: id,
          response: ResponseTypeStatus.success,
        );
      }
    } on DioException catch (e) {
      if (e.response?.statusCode == 401) {
        log('Error: ${e.response?.data}');
        return CartResponseModel(response: ResponseTypeStatus.notAuthorized);
      }
      log('(else): ${e.response?.statusCode} ${e.response?.data}');
    } catch (e) {
      log('Error in adding product to cart: $e');
    }
    return CartResponseModel(response: ResponseTypeStatus.error);
  }

  @override
  Future<List<CartModel>> fetchAllCartItems() async {
    List<CartModel> cartItems = [];
    final url = '$baseUrl$cart';

    final token = await authLocalDataSource.getAccessToken();
    final refreshToken = await authLocalDataSource.getRefreshToken();

    if (token.isNotEmpty && refreshToken.isNotEmpty) {
      final headers = {
        'Authorization': 'Bearer $token',
        'refreshToken': 'Bearer $refreshToken'
      };

      log('Cart header: $headers');

      try {
        final response = await dio.get(
          url,
          options: Options(headers: headers),
        );

        if (response.statusCode == 200) {
          var data = response.data;
          var productList = data['data'] as List;
          cartItems = productList.map((product) {
            return CartModel.fromJson(product);
          }).toList();
          _saveToken(response);
          log('Fetch cart success ${response.statusCode} ${cartItems.length}');
          return cartItems;
        }
        log('(else) ${response.statusCode} ${response.data}');
      } catch (e) {
        log('Error in fetch all cart items: $e');
      }
    }
    return [];
  }

  @override
  Future<ResponseTypeStatus> updateQuantity(String productId, int count) async {
    final url = '$baseUrl$cart/$productId';
    final body = {'count': count};
    log('URL: $url');

    final token = await authLocalDataSource.getAccessToken();
    final refreshToken = await authLocalDataSource.getRefreshToken();

    final headers = {
      'Authorization': 'Bearer $token',
      'refreshToken': 'Bearer $refreshToken'
    };

    try {
      final response = await dio.patch(
        url,
        data: body,
        options: Options(headers: headers),
      );

      if (response.statusCode == 200) {
        log('Success: ${response.data}');
        _saveToken(response);
        return ResponseTypeStatus.success;
      }
      log('(else) ${response.statusCode} ${response.data}');
    } catch (e) {
      log('Error in updating cart product quantity $e');
    }
    return ResponseTypeStatus.error;
  }

  @override
  Future<List<CartModel>> cartCheckout() async {
    final url = '$baseUrl$checkout';
    final token = await authLocalDataSource.getAccessToken();
    final refreshToken = await authLocalDataSource.getRefreshToken();

    final headers = {
      'Authorization': 'Bearer $token',
      'refreshToken': 'Bearer $refreshToken'
    };

    try {
      final response = await dio.get(url, options: Options(headers: headers));
      if (response.statusCode == 200) {
        final cartItems = response.data['data']['cartItems'] as List;
        final grandTotal = response.data['data']['grandTotal'];
        final products = cartItems.map((e) {
          final item = CartModel.fromJson(e);
          item.totalAmountOnCheckout = grandTotal;
          return item;
        }).toList();
        _saveToken(response);
        return products;
      }
    } on DioException catch (e) {
      if (e.response?.statusCode == 400) {
        log(e.response?.data['message']);
        return [];
      }
      log('Dio exception on cart checkout: $e');
    } catch (e) {
      log('Exception on cart checkout: $e');
    }
    return [];
  }

  @override
  Future<ResponseTypeStatus> deleteItem(String productId) async {
    final url = '$baseUrl$cart/$productId';
    final token = await authLocalDataSource.getAccessToken();
    final refreshToken = await authLocalDataSource.getRefreshToken();

    final headers = {
      'Authorization': 'Bearer $token',
      'refreshToken': 'Bearer $refreshToken'
    };

    try {
      final response =
          await dio.delete(url, options: Options(headers: headers));

      if (response.statusCode == 200 || response.statusCode == 201) {
        log('Item removed from cart successfully: ${response.statusCode}');
        _saveToken(response);
        return ResponseTypeStatus.success;
      }
    } on DioException catch (e) {
      log('Dio exception on removing from cart: ${e.response?.statusCode} ${e.response?.data}');
    } catch (e) {
      log('Exception on removing from cart: $e');
    }
    return ResponseTypeStatus.error;
  }

  Future<void> _saveToken(Response response) async {
    final accessToken = response.data['accessToken'];
    final refreshToken = response.data['refreshToken'];
    if (accessToken != null && refreshToken != null) {
      await authLocalDataSource.saveAccessToken(accessToken);
      await authLocalDataSource.saveRefreshToken(refreshToken);
    }
  }
}

class CartResponseModel {
  final dynamic data;
  final ResponseTypeStatus response;

  CartResponseModel({
    this.data,
    required this.response,
  });
}
