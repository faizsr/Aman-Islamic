import 'package:aman_mobile/src/core/common/network_image_with_loader.dart';
import 'package:aman_mobile/src/core/router/app_router_constants.dart';
import 'package:aman_mobile/src/core/styles/app_colors.dart';
import 'package:aman_mobile/src/core/utils/constants/app_constants.dart';
import 'package:aman_mobile/src/features/store/data/models/order_model.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class OrderCard extends StatelessWidget {
  const OrderCard({
    super.key,
    required this.order,
  });

  final OrderModel order;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Get.toNamed(AppRouterConstants.orderDetail, arguments: order);
      },
      child: Container(
        height: 60,
        color: AppColors.transparent,
        padding: EdgeInsets.fromLTRB(16, 0, 16, 0),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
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
                children: [
                  Text(
                    order.userOrderId,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                  vSpace2,
                  Text(
                    order.productName,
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
            Center(child: Text(_getString(order.orderStatus!)))
          ],
        ),
      ),
    );
  }

  String _getString(OrderStatus status) {
    String result = '';
    if (status.initiated.isStatus) {
      result = 'Initialised';
    }
    if (status.shipped.isStatus) {
      result = 'Shipped';
    }
    if (status.outForDelivery.isStatus) {
      result = 'Out for Delivery';
    }
    if (status.delivered.isStatus) {
      result = 'Delivered';
    }
    if (status.cancelled.isCancelled) {
      result = 'Cancelled';
    }
    if (status.pending.isStatus) {
      result = 'Pending';
    }
    return result;
  }
}
