import 'package:aman_mobile/src/core/network/network_response_constants.dart';
import 'package:aman_mobile/src/features/store/data/models/address_model.dart';
import 'package:aman_mobile/src/features/store/data/models/order_model.dart';

abstract class OrderRemoteDataSource {
  Future<List<AddressModel>> fetchAllAddress();
  Future<ResponseTypeStatus> saveAnOrder(
    String addressId,
    String paymentMethod,
  );
  Future<List<OrderModel>> fetchAllOrders();
  Future<OrderModel?> fetchOrderById(String orderId);
  Future<OrderModel?> cancelOrder(String orderId, String reason);
  Future<AddressModel?> addAddress(AddressModel address);
}
