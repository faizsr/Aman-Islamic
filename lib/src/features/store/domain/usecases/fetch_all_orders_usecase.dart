import 'package:aman_mobile/src/features/store/data/models/order_model.dart';
import 'package:aman_mobile/src/features/store/domain/repositories/order_repository.dart';

class FetchAllOrdersUsecase {
  final OrderRepository orderRepository;

  FetchAllOrdersUsecase({required this.orderRepository});

  Future<List<OrderModel>> call() async {
    return await orderRepository.fetchAllOrders();
  }
}
