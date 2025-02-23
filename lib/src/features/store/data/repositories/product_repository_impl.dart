import 'package:aman_mobile/src/features/store/data/data_sources/remote/product/product_remote_data_source.dart';
import 'package:aman_mobile/src/features/store/data/models/product_model.dart';
import 'package:aman_mobile/src/features/store/domain/repositories/product_repository.dart';

class ProductRepositoryImpl implements ProductRepository {
  final ProductRemoteDataSource productRemoteDataSource;

  ProductRepositoryImpl({required this.productRemoteDataSource});

  @override
  Future<List<ProductModel>> fetchAllProducts() async {
    return await productRemoteDataSource.fetchAllProducts();
  }

  @override
  Future<ProductModel?> fetchProductById(String productId) async {
    return await productRemoteDataSource.fetchProductById(productId);
  }
}
