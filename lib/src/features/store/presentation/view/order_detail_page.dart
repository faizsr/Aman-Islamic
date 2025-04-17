import 'package:aman_mobile/src/core/common/custom_appbar.dart';
import 'package:aman_mobile/src/core/common/k_circular_loading.dart';
import 'package:aman_mobile/src/core/common/k_text_button.dart';
import 'package:aman_mobile/src/core/styles/app_colors.dart';
import 'package:aman_mobile/src/core/utils/constants/app_constants.dart';
import 'package:aman_mobile/src/features/store/data/models/order_model.dart';
import 'package:aman_mobile/src/features/store/presentation/controllers/order_controller.dart';
import 'package:aman_mobile/src/features/store/presentation/widgets/order/cancel_order_bottom_sheet.dart';
import 'package:aman_mobile/src/features/store/presentation/widgets/order/order_product_card.dart';
import 'package:aman_mobile/src/features/store/presentation/widgets/order/order_step_tracker.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class OrderDetailPage extends StatefulWidget {
  const OrderDetailPage({super.key});

  @override
  State<OrderDetailPage> createState() => _OrderDetailPageState();
}

class _OrderDetailPageState extends State<OrderDetailPage>
    with SingleTickerProviderStateMixin {
  final orderCtlr = Get.find<OrderController>();
  late AnimationController _animationController;

  final order = Get.arguments as OrderModel;

  @override
  void initState() {
    super.initState();
    // fetching single order
    orderCtlr.fetchOrderById(order.orderedItemId);
    // animation for order tracking widget
    _animationController = AnimationController(
      duration: const Duration(seconds: 2),
      vsync: this,
    );
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final orderCtlr = Get.find<OrderController>();
    var seperator = Get.isDarkMode ? dHSeperator : lHSeperator;

    return Scaffold(
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
      appBar: CustomAppbar(
        title: '#${order.userOrderId}',
        borderLight: true,
        bgColor: Theme.of(context).primaryColor,
      ),
      body: Obx(() {
        if (orderCtlr.isSingleLoading.value) {
          return const KCircularLoading();
        }
        final newOrder = orderCtlr.order?.value;
        final relevantSteps = TrackingStepData.getSteps(orderCtlr.order!.value);
        _animationController.forward();
        return SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              vSpace16,
              OrderProductCard(order: order),
              vSpace16,
              seperator,
              buildOrderAddressTile(context, newOrder),
              seperator,
              OrderStepTracker(
                relevantSteps: relevantSteps,
                animationController: _animationController,
              ),
            ],
          ),
        );
      }),
      floatingActionButton: buildOrderCancelBtn(orderCtlr),
    );
  }

  Obx buildOrderCancelBtn(OrderController orderCtlr) {
    return Obx(() {
      if (orderCtlr.isSingleLoading.value) {
        return SizedBox.shrink();
      }
      final isCancelled =
          orderCtlr.order!.value.orderStatus!.cancelled.isCancelled;
      final isDelivered =
          orderCtlr.order!.value.orderStatus!.delivered.isStatus;
      if (!isCancelled && !isDelivered) {
        return Container(
          padding: EdgeInsets.fromLTRB(16, 0, 16, 0),
          height: 45,
          width: double.infinity,
          child: KTextButton(
            label: 'Cancel Order',
            bgColor: AppColors.green,
            onPressed: () {
              Get.bottomSheet(CancelOrderBottomSheet(order: order));
            },
          ),
        );
      }
      return SizedBox.shrink();
    });
  }

  Padding buildOrderAddressTile(BuildContext context, OrderModel? newOrder) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'DELIVERY ADDRESS:',
            style: Theme.of(context).textTheme.labelMedium?.copyWith(
                  color: Get.isDarkMode
                      ? AppColors.white.withValues(alpha: 0.8)
                      : AppColors.black.withValues(alpha: 0.6),
                ),
          ),
          vSpace8,
          Text(
            '${newOrder?.address?.name}, ${newOrder?.address?.phone}',
          ),
          vSpace2,
          Text(
            '${newOrder?.address?.address}, ${newOrder?.address?.pin}',
          ),
        ],
      ),
    );
  }
}
