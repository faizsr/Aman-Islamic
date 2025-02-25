import 'package:aman_mobile/src/core/network/network_response_constants.dart';
import 'package:aman_mobile/src/features/store/domain/repositories/product_repository.dart';

class DeleteCartItemUsecase {
  final ProductRepository productRepository;

  DeleteCartItemUsecase({required this.productRepository});

  Future<ResponseTypeStatus> call(String productId) async {
    return await productRepository.deleteItem(productId);
  }
}
