import 'package:aman_mobile/src/features/store/data/models/order_model.dart';
import 'package:aman_mobile/src/features/store/domain/repositories/order_repository.dart';

class FetchOrderByIdUsecase {
  final OrderRepository orderRepository;

  FetchOrderByIdUsecase({required this.orderRepository});

  Future<OrderModel?> call(String id) async {
    return await orderRepository.fetchOrderById(id);
  }
}
