import 'package:aman_mobile/src/core/common/k_text_button.dart';
import 'package:aman_mobile/src/core/styles/app_colors.dart';
import 'package:aman_mobile/src/core/utils/validators/input_validators.dart';
import 'package:aman_mobile/src/features/auth/presentation/widgets/auth_text_field.dart';
import 'package:aman_mobile/src/features/store/data/models/order_model.dart';
import 'package:aman_mobile/src/features/store/presentation/controllers/order_controller.dart';
import 'package:aman_mobile/src/features/store/presentation/widgets/order/order_product_card.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CancelOrderBottomSheet extends StatelessWidget {
  const CancelOrderBottomSheet({
    super.key,
    required this.order,
  });

  final OrderModel order;

  @override
  Widget build(BuildContext context) {
    final orderCtlr = Get.find<OrderController>();

    return Container(
      padding: EdgeInsets.fromLTRB(0, 20, 0, 20),
      decoration: BoxDecoration(
        color: Theme.of(context).primaryColor,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(20),
          topRight: Radius.circular(20),
        ),
      ),
      child: Form(
        key: orderCtlr.formKey,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            OrderProductCard(order: order),
            AuthTextField(
              label: 'Reason',
              maxLines: 3,
              borderColor: AppColors.teal,
              padding: EdgeInsets.all(16),
              hintText: 'Write your reason here...',
              controller: orderCtlr.cancelReasonCtlr,
              labelColor: Theme.of(context).textTheme.labelLarge!.color,
              validator: (value) => InputValidator.required(value, 'Reason'),
            ),
            Container(
              padding: EdgeInsets.fromLTRB(16, 0, 16, 0),
              height: 45,
              width: double.infinity,
              child: Obx(() {
                return KTextButton(
                  label: 'Confirm Cancelation',
                  bgColor: AppColors.green,
                  isLoading: orderCtlr.isBtnLoading.value,
                  onPressed: () {
                    if (orderCtlr.formKey.currentState!.validate()) {
                      orderCtlr.cancelOrder(order.orderedItemId);
                    }
                  },
                );
              }),
            )
          ],
        ),
      ),
    );
  }
}
