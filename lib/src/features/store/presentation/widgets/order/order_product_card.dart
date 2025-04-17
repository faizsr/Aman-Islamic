import 'package:aman_mobile/src/core/common/network_image_with_loader.dart';
import 'package:aman_mobile/src/core/styles/app_colors.dart';
import 'package:aman_mobile/src/core/utils/constants/app_constants.dart';
import 'package:aman_mobile/src/features/store/data/models/order_model.dart';
import 'package:flutter/material.dart';

class OrderProductCard extends StatelessWidget {
  const OrderProductCard({
    super.key,
    required this.order,
  });

  final OrderModel order;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {},
      child: Container(
        height: 60,
        color: AppColors.transparent,
        padding: EdgeInsets.fromLTRB(16, 0, 16, 0),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            SizedBox(
              height: 60,
              width: 60,
              child: Container(
                decoration: BoxDecoration(
                  color: AppColors.lightGreen.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: NetworkImageWithLoader(
                    order.productThumbnail,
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
                    order.productName,
                    maxLines: 1,
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                  vSpace2,
                  Text(
                    'Quantity: ${order.quantity}',
                    maxLines: 1,
                    style: Theme.of(context)
                        .textTheme
                        .bodyMedium
                        ?.copyWith(color: AppColors.lightGreen),
                  ),
                ],
              ),
            ),
            hSpace24,
            Text(
              '${order.totalListPrice} AED',
              style: Theme.of(context).textTheme.titleMedium,
            )
          ],
        ),
      ),
    );
  }
}
