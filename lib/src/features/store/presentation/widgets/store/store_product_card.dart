import 'package:aman_mobile/src/core/common/loading_skelton.dart';
import 'package:aman_mobile/src/core/common/network_image_with_loader.dart';
import 'package:aman_mobile/src/core/helper/responsive_helper.dart';
import 'package:aman_mobile/src/core/router/app_router_constants.dart';
import 'package:aman_mobile/src/core/styles/app_colors.dart';
import 'package:aman_mobile/src/core/utils/constants/app_constants.dart';
import 'package:aman_mobile/src/features/store/data/models/product_model.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ProductCard extends StatelessWidget {
  const ProductCard({
    super.key,
    this.product,
    this.isLoading = false,
  });

  final ProductModel? product;
  final bool isLoading;

  @override
  Widget build(BuildContext context) {
    double w = ResponsiveHelper.getWidth(context);

    return GestureDetector(
      onTap: product != null
          ? () => Get.toNamed(
                AppRouterConstants.product,
                arguments: {'productId': product!.id},
              )
          : null,
      child: SizedBox(
        width: (w / 2) - 24,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            AspectRatio(
              aspectRatio: 3.6 / 4,
              child: Container(
                decoration: BoxDecoration(
                  color: AppColors.lightGreen.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: product != null
                    ? ClipRRect(
                        borderRadius: BorderRadius.circular(10),
                        child: NetworkImageWithLoader(
                          product!.thumbnail,
                          fit: BoxFit.cover,
                        ),
                      )
                    : null,
              ),
            ),
            vSpace8,
            if (product != null)
              Text(
                product!.name,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: Theme.of(context).textTheme.labelLarge,
              ),
            if (isLoading) LoadingSkelton(width: w / 2.5),
            vSpace8,
            if (product != null)
              Row(
                children: [
                  // Image.asset(AppAssets.pointCoin, width: 16),
                  // hSpace4,
                  // Text(
                  //   'Discount 10%',
                  //   style: Theme.of(context).textTheme.bodySmall,
                  // ),
                  // const Spacer(),
                  Text(
                    'AED ${product!.price}',
                    style: Theme.of(context)
                        .textTheme
                        .labelLarge
                        ?.copyWith(fontWeight: FontWeight.w600),
                  ),
                ],
              ),
            if (isLoading) LoadingSkelton(width: w / 5)
          ],
        ),
      ),
    );
  }
}
