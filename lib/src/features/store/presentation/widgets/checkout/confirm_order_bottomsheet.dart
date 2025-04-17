import 'dart:developer';

import 'package:aman_mobile/src/core/common/k_text_button.dart';
import 'package:aman_mobile/src/core/styles/app_colors.dart';
import 'package:aman_mobile/src/core/styles/app_textstyles.dart';
import 'package:aman_mobile/src/core/utils/constants/app_constants.dart';
import 'package:aman_mobile/src/features/store/data/models/address_model.dart';
import 'package:aman_mobile/src/features/store/presentation/controllers/cart_controller.dart';
import 'package:aman_mobile/src/features/store/presentation/controllers/order_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ConfirmOrderBottomsheet extends StatelessWidget {
  const ConfirmOrderBottomsheet({
    super.key,
    required this.address,
    required this.paymentMethod,
    required this.totalAmount,
  });

  final AddressModel address;
  final String paymentMethod;
  final String totalAmount;

  @override
  Widget build(BuildContext context) {
    final orderCtlr = Get.find<OrderController>();
    final cartCtlr = Get.find<CartController>();
    final subTitleTextStyle = Theme.of(context)
        .textTheme
        .bodyMedium
        ?.copyWith(fontFamily: sfPro, color: AppColors.lightGreen);
    final valueTextStyle =
        Theme.of(context).textTheme.bodyMedium?.copyWith(fontFamily: sfPro);

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Theme.of(context).primaryColor,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(24),
          topRight: Radius.circular(24),
        ),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          vSpace4,
          Text(
            'Confirm Order!',
            style: Theme.of(context)
                .textTheme
                .titleLarge
                ?.copyWith(fontWeight: FontWeight.w600),
          ),
          vSpace4,
          Text(
            'Please ensure the provided details are valid and confirm your order.',
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  fontFamily: sfPro,
                  color: Get.isDarkMode
                      ? AppColors.white.withValues(alpha: 0.8)
                      : AppColors.black.withValues(alpha: 0.6),
                ),
          ),
          vSpace20,
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Delivery Address:',
                style: subTitleTextStyle,
              ),
              hSpace12,
              Expanded(
                child: Text(
                  address.address,
                  style: valueTextStyle,
                  textAlign: TextAlign.end,
                ),
              ),
            ],
          ),
          vSpace12,
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Payment Method:',
                style: subTitleTextStyle,
              ),
              Text(
                paymentMethod,
                style: valueTextStyle,
              )
            ],
          ),
          vSpace12,
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Total Amount:',
                style: subTitleTextStyle,
              ),
              Text(
                '$totalAmount AED',
                style: AppTextstyles.subTitlemd,
              ),
            ],
          ),
          vSpace20,
          Row(
            children: [
              Expanded(
                child: SizedBox(
                  height: 45,
                  child: KTextButton(
                    label: 'Cancel',
                    borderRadius: 8,
                    iconColor: Theme.of(context).textTheme.bodyLarge!.color,
                    bgColor: AppColors.teal.withValues(alpha: 0.2),
                    onPressed: () => Get.back(),
                  ),
                ),
              ),
              hSpace12,
              Expanded(
                child: SizedBox(
                  height: 45,
                  child: Obx(() {
                    return KTextButton(
                      borderRadius: 8,
                      label: 'Confirm',
                      bgColor: AppColors.green,
                      isLoading: orderCtlr.isBtnLoading.value,
                      onPressed: () {
                        AddressModel? addressModel;
                        if (cartCtlr.addresses.isEmpty) {
                          addressModel = address;
                        } else {
                          addressModel = cartCtlr.addresses[0];
                        }
                        log('Address Id: ${addressModel.id}');
                        orderCtlr.saveAnOrder(addressModel.id ?? '', 'cod');
                      },
                    );
                  }),
                ),
              ),
            ],
          ),
          vSpace12,
        ],
      ),
    );
  }
}
