import 'package:aman_mobile/src/core/common/network_image_with_loader.dart';
import 'package:aman_mobile/src/core/styles/app_colors.dart';
import 'package:aman_mobile/src/core/utils/constants/app_constants.dart';
import 'package:aman_mobile/src/features/store/data/models/cart_model.dart';
import 'package:flutter/material.dart';

class CheckoutProductTile extends StatelessWidget {
  const CheckoutProductTile({
    super.key,
    required this.item,
  });

  final CartModel item;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 60,
      width: double.infinity,
      child: Row(
        children: [
          AspectRatio(
            aspectRatio: 1,
            child: Container(
              decoration: BoxDecoration(
                color: AppColors.teal.withValues(alpha: 0.2),
                borderRadius: BorderRadius.circular(6),
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(6),
                child: NetworkImageWithLoader(
                  item.productThumbnail,
                  fit: BoxFit.cover,
                ),
              ),
            ),
          ),
          hSpace12,
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  item.productName,
                  maxLines: 1,
                  style: Theme.of(context)
                      .textTheme
                      .labelLarge
                      ?.copyWith(fontFamily: sfPro),
                ),
                vSpace4,
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Quantity: ${item.quantity}',
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          fontFamily: sfPro, color: AppColors.lightGreen),
                    ),
                    Text(
                      '${item.totalPrice} AED',
                      style: Theme.of(context)
                          .textTheme
                          .labelLarge
                          ?.copyWith(color: AppColors.lightGreen),
                    ),
                  ],
                ),
              ],
            ),
          )
        ],
      ),
    );
  }
}
