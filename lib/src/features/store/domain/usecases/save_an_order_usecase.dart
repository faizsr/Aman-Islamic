import 'package:aman_mobile/src/core/network/network_response_constants.dart';
import 'package:aman_mobile/src/features/store/domain/repositories/order_repository.dart';

class SaveAnOrderUsecase {
  final OrderRepository orderRepository;

  SaveAnOrderUsecase({required this.orderRepository});

  Future<ResponseTypeStatus> call(
    String addressId,
    String paymentMethod,
  ) async {
    return await orderRepository.saveAnOrder(addressId, paymentMethod);
  }
}
