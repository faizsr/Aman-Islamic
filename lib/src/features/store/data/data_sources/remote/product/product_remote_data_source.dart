import 'package:aman_mobile/src/features/store/data/models/category_model.dart';
import 'package:aman_mobile/src/features/store/data/models/product_model.dart';

abstract class ProductRemoteDataSource {
  Future<List<ProductModel>> fetchAllProducts(Map<String, dynamic> queries);
  Future<ProductModel?> fetchProductById(String productId);
  Future<List<CategoryModel>> fetchAllCategories();
}
