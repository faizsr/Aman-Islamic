import 'package:aman_mobile/src/core/common/custom_appbar.dart';
import 'package:aman_mobile/src/core/common/k_search_field.dart';
import 'package:aman_mobile/src/core/common/network_image_with_loader.dart';
import 'package:aman_mobile/src/core/router/app_router_constants.dart';
import 'package:aman_mobile/src/core/styles/app_colors.dart';
import 'package:aman_mobile/src/core/utils/constants/app_constants.dart';
import 'package:aman_mobile/src/features/store/data/models/product_model.dart';
import 'package:aman_mobile/src/features/store/presentation/controllers/product_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_rx/src/rx_workers/utils/debouncer.dart';

class ProductSearchListPage extends StatelessWidget {
  const ProductSearchListPage({super.key});

  @override
  Widget build(BuildContext context) {
    final productCtlr = Get.find<ProductController>();
    final debouncer = Debouncer(delay: Duration(milliseconds: 200));

    return Scaffold(
      appBar: CustomAppbar(
        title: 'Search',
        centerTitle: true,
        border: false,
        bgColor: Theme.of(context).primaryColor,
      ),
      body: GestureDetector(
        onTap: () => FocusScope.of(context).unfocus(),
        child: Container(
          color: AppColors.transparent,
          padding: const EdgeInsets.fromLTRB(16, 4, 16, 16),
          child: Column(
            children: [
              KSearchField(
                onChanged: (val) {
                  debouncer.call(
                    () => productCtlr.searchProducts(val),
                  );
                },
              ),
              Expanded(
                child: Obx(() {
                  if (productCtlr.searchResult.isEmpty) {
                    return Center(child: Text('No products found'));
                  }
                  return ListView.separated(
                    padding: EdgeInsets.fromLTRB(0, 16, 0, 16),
                    itemCount: productCtlr.searchResult.length,
                    separatorBuilder: (context, index) => vSpace16,
                    itemBuilder: (context, index) {
                      final product = productCtlr.searchResult[index];
                      return buildProductCard(product, context);
                    },
                  );
                }),
              )
            ],
          ),
        ),
      ),
    );
  }

  Widget buildProductCard(ProductModel product, BuildContext context) {
    return GestureDetector(
      onTap: () {
        FocusScope.of(context).unfocus();
        Get.toNamed(
          AppRouterConstants.product,
          arguments: {'productId': product.id},
        );
      },
      child: Container(
        color: AppColors.transparent,
        child: Row(
          children: [
            Container(
              height: 45,
              width: 45,
              decoration: BoxDecoration(
                color: AppColors.green.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(8),
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: NetworkImageWithLoader(
                  product.thumbnail,
                  fit: BoxFit.cover,
                ),
              ),
            ),
            hSpace12,
            Expanded(
              child: Text(
                product.name,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            )
          ],
        ),
      ),
    );
  }
}
