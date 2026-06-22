import 'package:aman_mobile/src/core/common/k_radio_list_tile.dart';
import 'package:aman_mobile/src/core/styles/app_colors.dart';
import 'package:aman_mobile/src/core/utils/constants/app_constants.dart';
import 'package:aman_mobile/src/core/utils/validators/input_validators.dart';
import 'package:aman_mobile/src/features/auth/presentation/widgets/auth_text_field.dart';
import 'package:aman_mobile/src/features/store/presentation/controllers/cart_controller.dart';
import 'package:aman_mobile/src/features/store/presentation/controllers/order_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CheckoutAddressCard extends StatefulWidget {
  const CheckoutAddressCard({super.key});

  @override
  State<CheckoutAddressCard> createState() => _CheckoutAddressCardState();
}

class _CheckoutAddressCardState extends State<CheckoutAddressCard> {
  final cartCtlr = Get.find<CartController>();
  final orderCtlr = Get.find<OrderController>();

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      if (cartCtlr.addresses.isEmpty) {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            buildTitle(true),
            vSpace8,
            AuthTextField(
              hintText: 'Full name',
              cursorColor: AppColors.black,
              labelColor: AppColors.black,
              controller: orderCtlr.nameCtlr,
              validator: InputValidator.name,
              borderColor: AppColors.green.withValues(alpha: 0.2),
            ),
            vSpace12,
            AuthTextField(
              hintText: 'Address',
              cursorColor: AppColors.black,
              labelColor: AppColors.black,
              controller: orderCtlr.addressCtlr,
              validator: (val) {
                return InputValidator.required(val, 'Address');
              },
              borderColor: AppColors.green.withValues(alpha: 0.2),
            ),
            vSpace12,
            Row(
              children: [
                Expanded(
                  child: AuthTextField(
                    hintText: 'PO Code',
                    cursorColor: AppColors.black,
                    labelColor: AppColors.black,
                    controller: orderCtlr.pincodeCtlr,
                    validator: (val) {
                      return InputValidator.required(val, 'PO Code');
                    },
                    borderColor: AppColors.green.withValues(alpha: 0.2),
                  ),
                ),
                hSpace12,
                Expanded(
                  child: AuthTextField(
                    hintText: 'Phone',
                    cursorColor: AppColors.black,
                    labelColor: AppColors.black,
                    controller: orderCtlr.phoneCtlr,
                    validator: InputValidator.phone,
                    borderColor: AppColors.green.withValues(alpha: 0.2),
                  ),
                ),
              ],
            ),
          ],
        );
      }
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          buildTitle(false),
          vSpace8,
          MediaQuery.removePadding(
            context: context,
            removeBottom: true,
            child: ListView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: cartCtlr.addresses.length,
              itemBuilder: (context, index) {
                final address = cartCtlr.addresses[index];
                return KRadioListTile(
                  title: '${address.name}, ${address.pin}',
                  subTitle: address.address,
                  value: 'address',
                  groupValue: 'address',
                  border: true,
                  onChanged: (val) {},
                );
              },
            ),
          ),
        ],
      );
    });
  }

  Widget buildTitle(bool isEmtpy) {
    return Text(
      'DELIVERY ADDRESS',
      style: Theme.of(
        context,
      ).textTheme.labelMedium?.copyWith(fontFamily: sfPro),
    );
  }
}
