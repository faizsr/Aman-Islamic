import 'package:aman_mobile/src/features/store/data/data_sources/remote/cart/cart_remote_data_source_impl.dart';
import 'package:aman_mobile/src/features/store/domain/repositories/product_repository.dart';

class AddToCartUsecase {
  final ProductRepository productRepository;

  AddToCartUsecase({required this.productRepository});

  Future<CartResponseModel> call(String productId) async {
    return await productRepository.addtoCart(productId);
  }
}
