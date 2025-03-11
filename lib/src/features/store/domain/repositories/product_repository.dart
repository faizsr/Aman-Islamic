import 'package:aman_mobile/src/core/network/network_response_constants.dart';
import 'package:aman_mobile/src/features/store/data/data_sources/remote/cart/cart_remote_data_source_impl.dart';
import 'package:aman_mobile/src/features/store/data/models/cart_model.dart';
import 'package:aman_mobile/src/features/store/data/models/category_model.dart';
import 'package:aman_mobile/src/features/store/data/models/product_model.dart';

abstract class ProductRepository {
  Future<List<ProductModel>> fetchAllProducts(Map<String, dynamic> queries);
  Future<ProductModel?> fetchProductById(String productId);
  Future<CartResponseModel> addtoCart(String productId);
  Future<List<CartModel>> fetchAllCartItems();
  Future<ResponseTypeStatus> updateQuantity(String productId, int count);
  Future<List<CartModel>> cartCheckout();
  Future<ResponseTypeStatus> deleteItem(String productId);
  Future<List<CategoryModel>> fetchAllCategories();
}
