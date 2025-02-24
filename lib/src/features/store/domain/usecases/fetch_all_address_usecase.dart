import 'package:aman_mobile/src/features/store/data/models/address_model.dart';
import 'package:aman_mobile/src/features/store/domain/repositories/order_repository.dart';

class FetchAllAddressUsecase {
  final OrderRepository orderRepository;

  FetchAllAddressUsecase({required this.orderRepository});

  Future<List<AddressModel>> call() async {
    return orderRepository.fetchAllAddress();
  }
}
