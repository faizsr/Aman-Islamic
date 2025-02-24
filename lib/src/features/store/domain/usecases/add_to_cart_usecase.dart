import 'package:aman_mobile/src/core/network/network_response_constants.dart';
import 'package:aman_mobile/src/features/store/domain/repositories/product_repository.dart';

class AddToCartUsecase {
  final ProductRepository productRepository;

  AddToCartUsecase({required this.productRepository});

  Future<ResponseTypeStatus> call(String productId) async {
    return await productRepository.addtoCart(productId);
  }
}
