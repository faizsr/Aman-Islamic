import 'package:aman_mobile/src/features/store/data/models/product_model.dart';
import 'package:aman_mobile/src/features/store/domain/repositories/product_repository.dart';

class FetchProductUsecase {
  final ProductRepository productRepository;

  FetchProductUsecase({required this.productRepository});

  Future<ProductModel?> call(String productId) async {
    return await productRepository.fetchProductById(productId);
  }
}
