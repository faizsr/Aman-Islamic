import 'package:aman_mobile/src/core/common/refresh_widget.dart';
import 'package:aman_mobile/src/core/common/shimmer_animate.dart';
import 'package:aman_mobile/src/features/store/presentation/controllers/product_controller.dart';
import 'package:aman_mobile/src/features/store/presentation/widgets/store/store_page_appbar.dart';
import 'package:aman_mobile/src/features/store/presentation/widgets/store/store_product_card.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pull_to_refresh_flutter3/pull_to_refresh_flutter3.dart';

class StoreProductsListPage extends StatefulWidget {
  const StoreProductsListPage({super.key});

  @override
  State<StoreProductsListPage> createState() => _StoreProductsListPageState();
}

class _StoreProductsListPageState extends State<StoreProductsListPage> {
  final _refreshController = RefreshController();
  final productCtlr = Get.find<ProductController>();

  @override
  void initState() {
    Future.microtask(() => productCtlr.fetchAllProducts(true));
    super.initState();
  }

  Future<void> _onRefresh() async {
    try {
      await productCtlr.fetchAllProducts(true);
      _refreshController.refreshCompleted();
    } catch (e) {
      _refreshController.refreshFailed();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const StorePageAppbar(),
      body: RefreshWidget(
        onRefresh: _onRefresh,
        onLoading: () async {
          await productCtlr.fetchAllProducts();
          _refreshController.loadComplete();
        },
        refreshController: _refreshController,
        child: Obx(() {
          final isLoading = productCtlr.isLoading.value;
          if (isLoading) {
            return SingleChildScrollView(
              physics: const BouncingScrollPhysics(),
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 16),
              child: Wrap(
                spacing: 16,
                runSpacing: 24,
                crossAxisAlignment: WrapCrossAlignment.center,
                children: List.generate(
                  10,
                  (index) => ShimmerAnimate(
                    child: ProductCard(isLoading: true),
                  ),
                ),
              ),
            );
          }
          final products = productCtlr.products;
          if (products.isEmpty) {
            return Center(child: Text('No products found'));
          }
          return SingleChildScrollView(
            physics: const BouncingScrollPhysics(),
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 16),
            child: Wrap(
              spacing: 16,
              runSpacing: 24,
              crossAxisAlignment: WrapCrossAlignment.center,
              children: List.generate(
                products.length,
                (index) => ProductCard(product: products[index]),
              ),
            ),
          );
        }),
      ),
    );
  }
}
