import 'package:aman_mobile/src/core/network/network_response_constants.dart';
import 'package:aman_mobile/src/features/store/data/data_sources/remote/cart/cart_remote_data_source.dart';
import 'package:aman_mobile/src/features/store/data/data_sources/remote/cart/cart_remote_data_source_impl.dart';
import 'package:aman_mobile/src/features/store/data/data_sources/remote/product/product_remote_data_source.dart';
import 'package:aman_mobile/src/features/store/data/models/cart_model.dart';
import 'package:aman_mobile/src/features/store/data/models/category_model.dart';
import 'package:aman_mobile/src/features/store/data/models/product_model.dart';
import 'package:aman_mobile/src/features/store/domain/repositories/product_repository.dart';

class ProductRepositoryImpl implements ProductRepository {
  final ProductRemoteDataSource productRemoteDataSource;
  final CartRemoteDataSource cartRemoteDataSource;

  ProductRepositoryImpl({
    required this.productRemoteDataSource,
    required this.cartRemoteDataSource,
  });

  @override
  Future<List<ProductModel>> fetchAllProducts(
    Map<String, dynamic> queries,
  ) async {
    return await productRemoteDataSource.fetchAllProducts(queries);
  }

  @override
  Future<ProductModel?> fetchProductById(String productId) async {
    return await productRemoteDataSource.fetchProductById(productId);
  }

  @override
  Future<CartResponseModel> addtoCart(String productId) async {
    return await cartRemoteDataSource.addtoCart(productId);
  }

  @override
  Future<List<CartModel>> fetchAllCartItems() async {
    return await cartRemoteDataSource.fetchAllCartItems();
  }

  @override
  Future<ResponseTypeStatus> updateQuantity(String productId, int count) async {
    return await cartRemoteDataSource.updateQuantity(productId, count);
  }

  @override
  Future<List<CartModel>> cartCheckout() async {
    return await cartRemoteDataSource.cartCheckout();
  }

  @override
  Future<ResponseTypeStatus> deleteItem(String productId) async {
    return await cartRemoteDataSource.deleteItem(productId);
  }

  @override
  Future<List<CategoryModel>> fetchAllCategories() async {
    return await productRemoteDataSource.fetchAllCategories();
  }
}
