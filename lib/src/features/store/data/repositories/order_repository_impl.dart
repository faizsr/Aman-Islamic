import 'package:aman_mobile/src/core/network/network_response_constants.dart';
import 'package:aman_mobile/src/features/store/data/data_sources/remote/order/order_remote_data_source.dart';
import 'package:aman_mobile/src/features/store/data/models/address_model.dart';
import 'package:aman_mobile/src/features/store/domain/repositories/order_repository.dart';

class OrderRepositoryImpl implements OrderRepository {
  final OrderRemoteDataSource orderRemoteDataSource;

  OrderRepositoryImpl({required this.orderRemoteDataSource});

  @override
  Future<List<AddressModel>> fetchAllAddress() async {
    return await orderRemoteDataSource.fetchAllAddress();
  }

  @override
  Future<ResponseTypeStatus> saveAnOrder(
      String addressId, String paymentMethod) async {
    return await orderRemoteDataSource.saveAnOrder(addressId, paymentMethod);
  }
}
