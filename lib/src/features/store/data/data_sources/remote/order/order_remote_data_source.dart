import 'package:aman_mobile/src/core/network/network_response_constants.dart';
import 'package:aman_mobile/src/features/store/data/models/address_model.dart';

abstract class OrderRemoteDataSource {
  Future<List<AddressModel>> fetchAllAddress();
  Future<ResponseTypeStatus> saveAnOrder(
      String addressId, String paymentMethod);
}
