import 'package:aman_mobile/src/features/store/data/models/address_model.dart';
import 'package:aman_mobile/src/features/store/domain/repositories/order_repository.dart';

class AddAddressUsecase {
  final OrderRepository orderRepository;

  AddAddressUsecase({required this.orderRepository});

  Future<AddressModel?> call(AddressModel address) async {
    return await orderRepository.addAddress(address);
  }
}
