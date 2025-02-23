import 'package:aman_mobile/src/features/store/data/models/product_model.dart';

abstract class ProductRemoteDataSource {
  Future<List<ProductModel>> fetchAllProducts();
  Future<ProductModel?> fetchProductById(String productId);
}
