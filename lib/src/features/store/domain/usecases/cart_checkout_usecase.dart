import 'package:aman_mobile/src/features/store/data/models/cart_model.dart';
import 'package:aman_mobile/src/features/store/domain/repositories/product_repository.dart';

class CartCheckoutUsecase {
  final ProductRepository productRepository;

  CartCheckoutUsecase({required this.productRepository});

  Future<List<CartModel>> call() async {
    return productRepository.cartCheckout();
  }
}
