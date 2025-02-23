import 'dart:developer';

import 'package:aman_mobile/src/core/network/network_constants.dart';
import 'package:aman_mobile/src/features/store/data/data_sources/remote/product/product_remote_data_source.dart';
import 'package:aman_mobile/src/features/store/data/models/product_model.dart';
import 'package:dio/dio.dart';

class ProductRemoteDataSourceImpl implements ProductRemoteDataSource {
  final dio = Dio();
  final baseUrl = NetworkConstants.baseUrl;
  final products = '/products';
  final product = '/product';

  @override
  Future<List<ProductModel>> fetchAllProducts() async {
    final url = '$baseUrl$products';

    try {
      final response = await dio.get(url);
      if (response.statusCode == 200) {
        final data = response.data['data'] as List;
        final products = data.map((e) => ProductModel.fromJson(e)).toList();
        log('Products Length on api: ${data.length}');
        return products;
      }
    } on DioException catch (e) {
      log('Error in products fetching: ${e.response?.statusCode} ${e.response?.data}');
    } catch (e) {
      log('Error in products fetching: $e');
    }
    return [];
  }

  @override
  Future<ProductModel?> fetchProductById(String productId) async {
    final url = '$baseUrl$product/$productId';
    log('URL: $url');

    try {
      final response = await dio.get(url);
      if (response.statusCode == 200) {
        final data = response.data['data'];
        final product = ProductModel.fromJson(data);
        return product;
      }
    } on DioException catch (e) {
      log('Error in product fetching: ${e.response?.statusCode} ${e.response?.data}');
    } catch (e) {
      log('Error in product fetching: $e');
    }
    return null;
  }
}
