import 'package:aman_mobile/src/features/store/data/models/order_model.dart';
import 'package:aman_mobile/src/features/store/domain/repositories/order_repository.dart';

class CancelOrderUsecase {
  final OrderRepository orderRepository;

  CancelOrderUsecase({required this.orderRepository});

  Future<OrderModel?> call(String orderId, String reason) async {
    return await orderRepository.cancelOrder(orderId, reason);
  }
}
