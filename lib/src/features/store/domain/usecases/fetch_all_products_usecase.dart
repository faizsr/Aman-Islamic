import 'package:aman_mobile/src/features/store/data/models/product_model.dart';
import 'package:aman_mobile/src/features/store/domain/repositories/product_repository.dart';

class FetchAllProductsUsecase {
  final ProductRepository productRepository;

  FetchAllProductsUsecase({required this.productRepository});

  Future<List<ProductModel>> call(Map<String, dynamic> queries) async {
    return await productRepository.fetchAllProducts(queries);
  }
}
