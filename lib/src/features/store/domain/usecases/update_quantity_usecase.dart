import 'package:aman_mobile/src/core/network/network_response_constants.dart';
import 'package:aman_mobile/src/features/store/domain/repositories/product_repository.dart';

class UpdateQuantityUsecase {
  final ProductRepository productRepository;

  UpdateQuantityUsecase({required this.productRepository});

  Future<ResponseTypeStatus> call(String productId, count) async {
    return await productRepository.updateQuantity(productId, count);
  }
}
