import 'package:aman_mobile/src/core/common/k_text_button.dart';
import 'package:aman_mobile/src/core/styles/app_colors.dart';
import 'package:aman_mobile/src/core/utils/constants/app_assets.dart';
import 'package:aman_mobile/src/core/utils/constants/app_constants.dart';
import 'package:aman_mobile/src/features/store/presentation/controllers/cart_controller.dart';
import 'package:lottie/lottie.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class OrderSuccessFailurePage extends StatelessWidget {
  const OrderSuccessFailurePage({super.key});

  _navigateToStore() {
    final cartCtlr = Get.find<CartController>();

    Future.microtask(
      () {
        cartCtlr.clearCart();
        Get.back();
        Get.back();
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, result) {
        _navigateToStore();
      },
      child: Scaffold(
        body: SafeArea(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(40, 0, 40, 40),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Lottie.asset(
                  AppAssets.orderSuccess,
                  repeat: false,
                  width: 200,
                  height: 200,
                  fit: BoxFit.cover,
                ),
                Text(
                  'Order Confirmed!',
                  style: Theme.of(context)
                      .textTheme
                      .titleLarge
                      ?.copyWith(fontWeight: FontWeight.bold),
                ),
                vSpace12,
                const Text(
                  "We'll send you a shipping confirmation email as soon as your order ships.",
                  textAlign: TextAlign.center,
                ),
                SizedBox(
                  height: 45,
                  width: double.infinity,
                  child: KTextButton(
                    label: 'View Order',
                    iconColor: AppColors.lightGreen,
                    onPressed: () {},
                  ),
                ),
                vSpace4,
                SizedBox(
                  height: 45,
                  width: double.infinity,
                  child: KTextButton(
                    label: 'Continue Shopping',
                    borderRadius: 8,
                    bgColor: AppColors.green,
                    onPressed: () => _navigateToStore(),
                  ),
                ),
                vSpace8,
              ],
            ),
          ),
        ),
      ),
    );
  }
}
