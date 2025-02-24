import 'package:aman_mobile/src/core/common/custom_appbar.dart';
import 'package:aman_mobile/src/core/common/k_circular_loading.dart';
import 'package:aman_mobile/src/core/common/k_text_button.dart';
import 'package:aman_mobile/src/core/styles/app_colors.dart';
import 'package:aman_mobile/src/core/styles/app_textstyles.dart';
import 'package:aman_mobile/src/core/utils/constants/app_constants.dart';
import 'package:aman_mobile/src/features/store/presentation/controllers/cart_controller.dart';
import 'package:aman_mobile/src/features/store/presentation/widgets/checkout/checkout_address_card.dart';
import 'package:aman_mobile/src/features/store/presentation/widgets/checkout/checkout_product_tile.dart';
import 'package:aman_mobile/src/features/store/presentation/widgets/checkout/confirm_order_bottomsheet.dart';
import 'package:aman_mobile/src/features/store/presentation/widgets/checkout/payment_method_card.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CheckoutPage extends StatefulWidget {
  const CheckoutPage({super.key});

  @override
  State<CheckoutPage> createState() => _CheckoutPageState();
}

class _CheckoutPageState extends State<CheckoutPage> {
  final cartCtlr = Get.find<CartController>();

  @override
  void initState() {
    cartCtlr.fetchAllAddresses();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      appBar: CustomAppbar(
        title: 'Order Checkout',
        borderLight: true,
        bgColor: AppColors.white,
      ),
      body: Obx(() {
        if (cartCtlr.isLoading2.value) {
          return KCircularLoading();
        }
        return Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              buildProductList(context),
              vSpace12,
              separator3,
              vSpace24,
              CheckoutAddressCard(),
              vSpace24,
              PaymentMethodCard(),
            ],
          ),
        );
      }),
      floatingActionButton: buildBtn(),
    );
  }

  Column buildProductList(BuildContext context) {
    return Column(
      children: [
        MediaQuery.removePadding(
          context: context,
          removeTop: true,
          removeBottom: true,
          child: ListView.separated(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: cartCtlr.checkoutItems.length,
            separatorBuilder: (ctx, _) => vSpace16,
            itemBuilder: (context, index) {
              final item = cartCtlr.checkoutItems[index];
              return CheckoutProductTile(item: item);
            },
          ),
        ),
        vSpace16,
        separator3,
        vSpace12,
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'AMOUNT TO PAY',
              style: Theme.of(context)
                  .textTheme
                  .labelLarge
                  ?.copyWith(fontFamily: sfPro, color: AppColors.lightGreen),
            ),
            Text(
              cartCtlr.checkoutItems.isNotEmpty
                  ? '${cartCtlr.checkoutItems[0].totalAmountOnCheckout} AED'
                  : '0 AED',
              style: AppTextstyles.subTitlemd,
            )
          ],
        ),
      ],
    );
  }

  Widget buildBtn() {
    return Obx(() {
      final isAddressEmpty = cartCtlr.addresses.isEmpty;
      return Container(
        padding: EdgeInsets.all(16),
        width: double.infinity,
        height: 80,
        child: KTextButton(
          bgColor: isAddressEmpty ? AppColors.teal : AppColors.green,
          label: 'Confirm Order',
          onPressed: isAddressEmpty ? null : onConfirmPressed,
        ),
      );
    });
  }

  void onConfirmPressed() {
    Get.bottomSheet(ConfirmOrderBottomsheet(
      address: cartCtlr.addresses.first,
      paymentMethod: 'Cash on Delivery',
      totalAmount: '${cartCtlr.checkoutItems[0].totalAmountOnCheckout}',
    ));
  }
}
