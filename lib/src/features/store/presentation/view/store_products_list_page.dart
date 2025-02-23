import 'dart:developer';

import 'package:aman_mobile/src/core/common/k_circular_loading.dart';
import 'package:aman_mobile/src/features/store/presentation/controllers/product_controller.dart';
import 'package:aman_mobile/src/features/store/presentation/widgets/store_page_appbar.dart';
import 'package:aman_mobile/src/features/store/presentation/widgets/store_product_card.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class StoreProductsListPage extends StatefulWidget {
  const StoreProductsListPage({super.key});

  @override
  State<StoreProductsListPage> createState() => _StoreProductsListPageState();
}

class _StoreProductsListPageState extends State<StoreProductsListPage> {
  final productCtlr = Get.find<ProductController>();

  @override
  void initState() {
    productCtlr.fetchAllProducts();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 6,
      child: Scaffold(
        appBar: const StorePageAppbar(),
        body: Obx(() {
          final isLoading = productCtlr.isLoading.value;
          if (isLoading) {
            log('Here');
            return KCircularLoading();
          }
          final products = productCtlr.products;
          return TabBarView(
            children: List.generate(
              6,
              (index) => SingleChildScrollView(
                physics: const BouncingScrollPhysics(),
                padding: const EdgeInsets.fromLTRB(16, 24, 16, 32),
                child: Wrap(
                  spacing: 16,
                  runSpacing: 24,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  children: List.generate(
                    products.length,
                    (index) => ProductCard(product: products[index]),
                  ),
                ),
              ),
            ),
          );
        }),
      ),
    );
  }
}
