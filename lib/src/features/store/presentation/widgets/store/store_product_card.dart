import 'package:aman_mobile/src/core/helper/responsive_helper.dart';
import 'package:aman_mobile/src/core/router/app_router_constants.dart';
import 'package:aman_mobile/src/core/styles/app_colors.dart';
import 'package:aman_mobile/src/core/utils/constants/app_assets.dart';
import 'package:aman_mobile/src/core/utils/constants/app_constants.dart';
import 'package:aman_mobile/src/features/store/data/models/product_model.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ProductCard extends StatelessWidget {
  const ProductCard({
    super.key,
    required this.product,
  });

  final ProductModel product;

  @override
  Widget build(BuildContext context) {
    double w = ResponsiveHelper.getWidth(context);

    return GestureDetector(
      onTap: () {
        Get.toNamed(
          AppRouterConstants.product,
          arguments: {'productId': product.id},
        );
      },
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
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(10),
                  child: Image(
                    image: NetworkImage(product.thumbnail),
                    fit: BoxFit.cover,
                  ),
                ),
              ),
            ),
            vSpace8,
            Text(
              product.name,
              maxLines: 1,
              style: Theme.of(context).textTheme.labelLarge,
            ),
            vSpace8,
            Row(
              children: [
                Image.asset(AppAssets.pointCoin, width: 16),
                hSpace4,
                Text(
                  'Discount 10%',
                  style: Theme.of(context).textTheme.bodySmall,
                ),
                const Spacer(),
                Text(
                  'AED ${product.price}',
                  style: Theme.of(context)
                      .textTheme
                      .labelLarge
                      ?.copyWith(fontWeight: FontWeight.w600),
                )
              ],
            )
          ],
        ),
      ),
    );
  }
}
