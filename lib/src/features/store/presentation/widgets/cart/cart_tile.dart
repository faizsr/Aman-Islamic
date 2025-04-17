import 'dart:developer';

import 'package:aman_mobile/src/core/common/k_check_box.dart';
import 'package:aman_mobile/src/core/common/k_icon_button.dart';
import 'package:aman_mobile/src/core/common/network_image_with_loader.dart';
import 'package:aman_mobile/src/core/helper/responsive_helper.dart';
import 'package:aman_mobile/src/core/styles/app_colors.dart';
import 'package:aman_mobile/src/core/styles/app_textstyles.dart';
import 'package:aman_mobile/src/core/utils/constants/app_constants.dart';
import 'package:aman_mobile/src/core/utils/constants/app_icons.dart';
import 'package:aman_mobile/src/features/store/data/models/cart_model.dart';
import 'package:aman_mobile/src/features/store/presentation/controllers/cart_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CartTile extends StatelessWidget {
  final CartModel product;

  const CartTile({
    super.key,
    required this.product,
  });

  @override
  Widget build(BuildContext context) {
    final cartCtlr = Get.find<CartController>();
    double h = ResponsiveHelper.getHeight(context);
    double w = ResponsiveHelper.getWidth(context);

    return SizedBox(
      height: 80,
      child: GestureDetector(
        onTap: () {
          if (cartCtlr.removedItemIds.isNotEmpty) {
            cartCtlr.removeCartItems(cartId: product.id);
          }
        },
        onLongPress: () {
          log('Here: ${product.productId}');
          cartCtlr.removeCartItems(cartId: product.id);
        },
        child: Container(
          color: AppColors.transparent,
          child: Row(
            children: [
              buildProductImage(),
              hSpace12,
              cartProductDetails(h, w, context),
            ],
          ),
        ),
      ),
    );
  }

  Widget cartProductDetails(double h, double w, BuildContext context) {
    return Expanded(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          vSpace4,
          Expanded(
            child: Text(
              product.productName,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: Theme.of(context)
                  .textTheme
                  .labelLarge
                  ?.copyWith(fontFamily: sfPro),
            ),
          ),
          vSpace20,
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              buildQuantityTile(context),
              Text(
                'AED ${product.totalPrice}',
                style: AppTextstyles.subTitlemd,
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget buildQuantityTile(BuildContext context) {
    final cartCtlr = Get.find<CartController>();

    return Row(
      children: [
        KIconButton(
          icon: AppIcons.minus,
          iconSize: 16,
          onPressed: () => cartCtlr.updateQuantity(product, false),
          padding: EdgeInsets.all(6),
          color: Theme.of(context).colorScheme.onPrimary,
          bgColor: Theme.of(context).colorScheme.secondary,
        ),
        hSpace12,
        Text('${product.quantity}'), // Use product.quantity directly
        hSpace12,
        KIconButton(
          padding: EdgeInsets.all(6),
          icon: AppIcons.plus,
          iconSize: 16,
          onPressed: () => cartCtlr.updateQuantity(product, true),
          color: Theme.of(context).colorScheme.onPrimary,
          bgColor: Theme.of(context).colorScheme.secondary,
        ),
      ],
    );
  }

  Widget buildProductImage() {
    final cartCtlr = Get.find<CartController>();

    return Obx(() {
      return Stack(
        children: [
          Container(
            height: 80,
            width: 80,
            decoration: BoxDecoration(
              color: AppColors.lightGreen.withValues(alpha: 0.2),
              borderRadius: BorderRadius.circular(6),
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(6),
              child: NetworkImageWithLoader(
                product.productThumbnail,
                fit: BoxFit.cover,
              ),
            ),
          ),
          if (cartCtlr.removedItemIds.contains(product.id))
            KCheckBox(check: true, disableGesture: true),
        ],
      );
    });
  }
}
