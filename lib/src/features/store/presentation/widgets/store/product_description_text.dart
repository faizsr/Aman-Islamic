import 'package:aman_mobile/src/core/styles/app_colors.dart';
import 'package:aman_mobile/src/core/utils/constants/app_constants.dart';
import 'package:aman_mobile/src/features/store/data/models/product_model.dart';
import 'package:flutter/material.dart';

class ProductDescriptionText extends StatelessWidget {
  const ProductDescriptionText({
    super.key,
    required this.product,
  });

  final ProductModel product;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Item description',
          style: Theme.of(context).textTheme.titleSmall?.copyWith(
              color: AppColors.black.withValues(alpha: 0.6), fontFamily: sfPro),
        ),
        vSpace8,
        Text(
          product.description,
          style: Theme.of(context)
              .textTheme
              .bodySmall
              ?.copyWith(fontFamily: sfPro),
        ),
        // vSpace8,
        // Text(
        //   'View More',
        //   style: Theme.of(context).textTheme.bodySmall?.copyWith(
        //       color: AppColors.black.withValues(alpha: 0.4),
        //       decoration: TextDecoration.underline,
        //       decorationColor: AppColors.black.withValues(alpha: 0.4),
        //       fontFamily: sfPro),
        // ),
      ],
    );
  }
}
