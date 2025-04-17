import 'package:aman_mobile/src/core/common/k_text_button.dart';
import 'package:aman_mobile/src/core/styles/app_colors.dart';
import 'package:aman_mobile/src/core/utils/constants/app_constants.dart';
import 'package:aman_mobile/src/features/store/presentation/controllers/cart_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CartBottomSheet extends StatelessWidget {
  const CartBottomSheet({
    super.key,
    required this.h,
    required this.w,
  });

  final double h;
  final double w;

  @override
  Widget build(BuildContext context) {
    final cartCtlr = Get.find<CartController>();

    return Container(
      decoration: BoxDecoration(
        border: Border(
          top: BorderSide(color: Theme.of(context).colorScheme.outline),
        ),
        color: Theme.of(context).primaryColor,
      ),
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 16),
      child: Obx(() {
        return Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Expanded(
              flex: 2,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Total Amount:',
                    style: TextStyle(fontSize: 12),
                  ),
                  Text(
                    '${cartCtlr.totalAmount.value} AED',
                    style: const TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
            hSpace12,
            Expanded(
              child: KTextButton(
                borderRadius: 8,
                padding: EdgeInsets.all(12),
                label: 'Checkout',
                bgColor: AppColors.green,
                isLoading: cartCtlr.isBtnLoading.value,
                onPressed: () {
                  cartCtlr.cartCheckout();
                },
              ),
            )
          ],
        );
      }),
    );
  }
}
