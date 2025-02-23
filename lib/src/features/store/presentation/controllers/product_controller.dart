import 'dart:developer';

import 'package:aman_mobile/src/features/store/data/models/product_model.dart';
import 'package:aman_mobile/src/features/store/domain/usecases/fetch_all_products_usecase.dart';
import 'package:aman_mobile/src/features/store/domain/usecases/fetch_product_usecase.dart';
import 'package:get/get.dart';

class ProductController extends GetxController {
  final FetchAllProductsUsecase fetchAllProductsUsecase;
  final FetchProductUsecase fetchProductUsecase;

  ProductController({
    required this.fetchAllProductsUsecase,
    required this.fetchProductUsecase,
  });

  RxList<ProductModel> products = <ProductModel>[].obs;
  Rx<ProductModel> product = ProductModel().obs;

  RxBool isLoading = RxBool(false);
  RxBool isSingleLoading = RxBool(false);

  Future<void> fetchAllProducts() async {
    isLoading(true);
    final result = await fetchAllProductsUsecase.call();
    if (result.isNotEmpty) {
      products(result);
      log('Products Length: ${result.length}');
    }
    isLoading(false);
  }

  Future<void> fetchProduct(String id) async {
    isSingleLoading(true);
    final result = await fetchProductUsecase.call(id);
    if (result != null) product(result);
    isSingleLoading(false);
  }
}
