import 'package:aman_mobile/src/core/network/network_response_constants.dart';
import 'package:aman_mobile/src/features/store/data/models/cart_model.dart';

abstract class CartRemoteDataSource {
  Future<ResponseTypeStatus> addtoCart(String productId);
  Future<List<CartModel>> fetchAllCartItems();
  Future<ResponseTypeStatus> updateQuantity(String productId, int count);
  Future<List<CartModel>> cartCheckout();
  Future<ResponseTypeStatus> deleteItem(String productId);
}
