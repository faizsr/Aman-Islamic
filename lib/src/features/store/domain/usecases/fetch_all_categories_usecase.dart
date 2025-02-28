import 'package:aman_mobile/src/features/store/data/models/category_model.dart';
import 'package:aman_mobile/src/features/store/domain/repositories/product_repository.dart';

class FetchAllCategoriesUsecase {
  final ProductRepository productRepository;

  FetchAllCategoriesUsecase({required this.productRepository});

  Future<List<CategoryModel>> call() async {
    return await productRepository.fetchAllCategories();
  }
}
