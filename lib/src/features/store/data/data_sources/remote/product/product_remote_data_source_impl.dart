import 'dart:developer';

import 'package:aman_mobile/src/core/network/network_constants.dart';
import 'package:aman_mobile/src/features/auth/data/data_sources/local/auth_local_data_source.dart';
import 'package:aman_mobile/src/features/store/data/data_sources/remote/product/product_remote_data_source.dart';
import 'package:aman_mobile/src/features/store/data/models/category_model.dart';
import 'package:aman_mobile/src/features/store/data/models/product_model.dart';
import 'package:dio/dio.dart';

class ProductRemoteDataSourceImpl implements ProductRemoteDataSource {
  final AuthLocalDataSource authLocalDataSource;

  ProductRemoteDataSourceImpl({required this.authLocalDataSource});

  final dio = Dio();
  final baseUrl = NetworkConstants.baseUrl;
  final products = '/products';
  final product = '/product';
  final categories = '/categories';

  @override
  Future<List<ProductModel>> fetchAllProducts(
      Map<String, dynamic> queries) async {
    final url = '$baseUrl$products';
    Map<String, dynamic> query = {};

    if (queries.containsKey('search')) {
      query.addAll(queries);
    } else if (queries.containsKey('categoryId')) {
      query.addAll(queries);
    } else if (queries.containsKey('subcategoryId')) {
      query.addAll(queries);
    } else if (queries.containsKey('sortField')) {
      query.addAll(queries);
    }
    log('Search query: $query');

    try {
      final response = await dio.get(url, queryParameters: query);
      if (response.statusCode == 200) {
        final data = response.data['data'] as List;
        final products = data.map((e) => ProductModel.fromJson(e)).toList();
        log('Products Length on api: ${data.length}');
        _saveToken(response);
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
        _saveToken(response);
        return product;
      }
    } on DioException catch (e) {
      log('Error in product fetching: ${e.response?.statusCode} ${e.response?.data}');
    } catch (e) {
      log('Error in product fetching: $e');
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
  Future<List<CategoryModel>> fetchAllCategories() async {
    final url = '${NetworkConstants.baseUrl}$categories';

    try {
      final response = await dio.get(url);
      if (response.statusCode == 200 || response.statusCode == 201) {
        final data = response.data['data'] as List;
        final categories = data
            .map(
              (e) => CategoryModel.fromJson(e),
            )
            .toList();
        return categories;
      }
    } on DioException catch (e) {
      log('Dio exception on getting categories: ${e.response?.statusCode} ${e.response?.data}');
    } catch (e) {
      log('Exception on getting categories: $e');
    }
    return [];
  }
}
