import 'package:aman_mobile/src/core/helper/responsive_helper.dart';
import 'package:aman_mobile/src/core/styles/app_colors.dart';
import 'package:aman_mobile/src/core/utils/constants/app_constants.dart';
import 'package:aman_mobile/src/features/store/data/models/order_model.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class OrderStepTracker extends StatelessWidget {
  const OrderStepTracker({
    super.key,
    required this.relevantSteps,
    required this.animationController,
  });

  final List<TrackingStepData> relevantSteps;
  final AnimationController animationController;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: List.generate(
          relevantSteps.length,
          (index) {
            bool isNextCompleted = index < relevantSteps.length - 1
                ? relevantSteps[index + 1].isCompleted ?? false
                : false;
            return TrackingStep(
              isNextCompleted: isNextCompleted,
              disableBottomPadding: index == relevantSteps.length - 1,
              trackingStep: relevantSteps[index],
              drawNextLine: index != relevantSteps.length - 1,
              animationController: animationController,
            );
          },
        ),
      ),
    );
  }
}

class TrackingStep extends StatelessWidget {
  final bool isNextCompleted;
  final bool drawNextLine;
  final bool disableBottomPadding;
  final TrackingStepData trackingStep;
  final AnimationController animationController;

  const TrackingStep({
    super.key,
    required this.isNextCompleted,
    required this.drawNextLine,
    required this.trackingStep,
    required this.animationController,
    required this.disableBottomPadding,
  });

  @override
  Widget build(BuildContext context) {
    double h = ResponsiveHelper.getHeight(context);
    double stepHeight = h / 8 > 100 ? h / 8 : 100;

    return Container(
      height: disableBottomPadding ? null : stepHeight,
      padding: const EdgeInsets.all(5),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Column(
            children: [
              Icon(
                CupertinoIcons.check_mark_circled_solid,
                size: 20,
                color: trackingStep.isCompleted!
                    ? Theme.of(context).colorScheme.tertiary
                    : AppColors.lightGreen.withValues(alpha: 0.2),
              ),
              vSpace8,
              if (drawNextLine)
                AnimatedBuilder(
                  animation: animationController,
                  builder: (context, child) {
                    return Container(
                      height: isNextCompleted
                          ? (stepHeight - 50) * animationController.value
                          : stepHeight - 50,
                      width: 2,
                      color: isNextCompleted
                          ? Theme.of(context).colorScheme.tertiary
                          : AppColors.lightGreen.withValues(alpha: 0.2),
                      child: child,
                    );
                  },
                ),
              vSpace8,
            ],
          ),
          hSpace16,
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Text(
                  '${trackingStep.title!} ${(trackingStep.isCompleted! ? 'on ${trackingStep.time}' : '')}',
                  style: Theme.of(context).textTheme.labelLarge,
                ),
                vSpace8,
                Text(
                  trackingStep.subtitle!,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: Theme.of(context)
                      .textTheme
                      .bodyMedium
                      ?.copyWith(color: AppColors.lightGreen),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class TrackingStepData {
  final IconData? icon;
  final String? subtitle;
  final String? title;
  final bool? isCompleted;
  final String? time;

  TrackingStepData({
    this.icon,
    this.title,
    this.subtitle,
    this.isCompleted,
    this.time,
  });

  static List<TrackingStepData> getSteps(OrderModel order) {
    const timeStyle = "dd-MM-yyyy 'at' hh:mm a";
    final steps = [
      TrackingStepData(
        icon: Icons.shopping_cart,
        title: 'Order Placed',
        subtitle: 'Your order has been placed successfully.',
        isCompleted: order.orderStatus?.initiated.isStatus,
        time: DateFormat(timeStyle).format(order.orderStatus!.initiated.time),
      ),
      TrackingStepData(
        icon: Icons.local_shipping,
        title: 'Shipped',
        subtitle: 'Your order has been shipped.',
        isCompleted: order.orderStatus?.shipped.isStatus,
        time: DateFormat(timeStyle).format(order.orderStatus!.shipped.time),
      ),
      TrackingStepData(
        icon: Icons.store,
        title: 'Out for Delivery',
        subtitle: 'Your order is out for delivery.',
        isCompleted: order.orderStatus?.outForDelivery.isStatus,
        time: DateFormat(timeStyle)
            .format(order.orderStatus!.outForDelivery.time),
      ),
      TrackingStepData(
        icon: Icons.home,
        title: 'Delivered',
        subtitle: 'Your order has been delivered.',
        isCompleted: order.orderStatus?.delivered.isStatus,
        time: DateFormat(timeStyle).format(order.orderStatus!.delivered.time),
      ),
      if (order.orderStatus!.cancelled.isCancelled)
        TrackingStepData(
          icon: Icons.cancel,
          title: 'Cancelled',
          subtitle: 'Your order has been cancelled.',
          isCompleted: order.orderStatus?.cancelled.isCancelled,
          time: DateFormat(timeStyle).format(order.orderStatus!.cancelled.time),
        ),
    ];

    if (order.orderStatus!.cancelled.isCancelled) {
      return steps.where((step) => step.isCompleted!).toList();
    }

    return steps;
  }
}
