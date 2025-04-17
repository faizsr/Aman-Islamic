import 'dart:developer';

import 'package:aman_mobile/src/features/store/data/models/category_model.dart';
import 'package:aman_mobile/src/features/store/data/models/product_model.dart';
import 'package:aman_mobile/src/features/store/domain/usecases/fetch_all_categories_usecase.dart';
import 'package:aman_mobile/src/features/store/domain/usecases/fetch_all_products_usecase.dart';
import 'package:aman_mobile/src/features/store/domain/usecases/fetch_product_usecase.dart';
import 'package:get/get.dart';

class ProductController extends GetxController {
  final FetchAllProductsUsecase fetchAllProductsUsecase;
  final FetchProductUsecase fetchProductUsecase;
  final FetchAllCategoriesUsecase fetchAllCategoriesUsecase;

  ProductController({
    required this.fetchAllProductsUsecase,
    required this.fetchProductUsecase,
    required this.fetchAllCategoriesUsecase,
  });

  RxList<ProductModel> products = <ProductModel>[].obs;
  Rx<ProductModel?> product = ProductModel().obs;
  RxList<ProductModel> searchResult = <ProductModel>[].obs;
  RxList<CategoryModel> categories = <CategoryModel>[].obs;
  RxList<SubcategoryModel> subCategories = <SubcategoryModel>[].obs;

  RxBool isLoading = RxBool(false);
  RxBool isSearchLoading = RxBool(false);
  RxBool isSingleLoading = RxBool(false);

  RxList<String> selectedCategories = <String>[].obs;
  RxList<String> selectedSubcategories = <String>[].obs;

  RxString sortType = RxString('latest');

  int currentPage = 1;
  bool hasMore = true;

  @override
  void onInit() {
    fetchAllCategory();
    super.onInit();
  }

  Future<void> fetchAllCategory() async {
    final result = await fetchAllCategoriesUsecase.call();
    if (result.isNotEmpty) {
      categories.value = result;
      for (var category in categories) {
        final subCategoryList = category.subcategories;
        subCategories.addAll(subCategoryList);
      }
      log('Category List Length: ${categories.length}');
      log('Sub Category List Length: ${subCategories.length}');
    }
  }

  Future<void> fetchAllProducts([bool onInitial = false]) async {
    Map<String, dynamic> query = {};
    if (sortType.value == 'latest') {
      query.addAll({'sortField': 'createdAt', 'sortValue': 'desc'});
    } else if (sortType.value == 'popular') {
      query.addAll({'sortField': 'sold', 'sortValue': 'asc'});
    } else if (sortType.value == 'low-to-high') {
      query.addAll({'sortField': 'price', 'sortValue': 'asc'});
    } else if (sortType.value == 'high-to-low') {
      query.addAll({'sortField': 'price', 'sortValue': 'desc'});
    }
    if (selectedCategories.isNotEmpty) {
      final categories = selectedCategories.join(',');
      query.addAll({'categoryId': categories});
    }
    if (selectedSubcategories.isNotEmpty) {
      final subcategories = selectedSubcategories.join(',');
      query.addAll({'subcategoryId': subcategories});
    }

    if (onInitial) {
      isLoading(true);
      currentPage = 1;
      products.clear();
      hasMore = true;
    } else {
      if (hasMore) currentPage++;
    }

    query.addAll({'page': currentPage}); // to paginate data

    if (hasMore) {
      final result = await fetchAllProductsUsecase.call(query);
      if (result.isNotEmpty) {
        products.addAll(result);
        hasMore = products.length < products[0].count;
        log('Products Length: ${products.length} ${products[0].count}');
      }
    } else {
      hasMore = false;
    }

    isLoading(false);
  }

  Future<void> searchProducts(String searchValue) async {
    Map<String, dynamic> query = {'search': searchValue};
    isSearchLoading(true);
    final result = await fetchAllProductsUsecase.call(query);
    if (result.isNotEmpty) {
      searchResult(result);
      log('Search Result Products Length: ${searchResult.length}');
    }
    isSearchLoading(false);
  }

  Future<void> fetchProduct(String id) async {
    isSingleLoading(true);
    final result = await fetchProductUsecase.call(id);
    if (result != null) product(result);
    isSingleLoading(false);
  }

  void filterProducts({
    String categoryId = '',
    String subcategoryId = '',
  }) async {
    if (categoryId.isNotEmpty) {
      if (selectedCategories.contains(categoryId)) {
        selectedCategories.remove(categoryId);
      } else {
        selectedCategories.add(categoryId);
      }
    }
    if (subcategoryId.isNotEmpty) {
      if (selectedSubcategories.contains(subcategoryId)) {
        selectedSubcategories.remove(subcategoryId);
      } else {
        selectedSubcategories.add(subcategoryId);
      }
    }
  }

  void clearFilters() {
    selectedCategories.clear();
    selectedSubcategories.clear();
  }

  void changeSortType(String type) {
    if (type == 'popular') {
      sortType.value = type;
    } else if (type == 'low-to-high') {
      sortType.value = type;
    } else if (type == 'high-to-low') {
      sortType.value = type;
    }
  }
}
