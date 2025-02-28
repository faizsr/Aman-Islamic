import 'package:aman_mobile/src/core/common/custom_appbar.dart';
import 'package:aman_mobile/src/core/common/k_circular_loading.dart';
import 'package:aman_mobile/src/core/common/k_icon_button.dart';
import 'package:aman_mobile/src/core/helper/responsive_helper.dart';
import 'package:aman_mobile/src/core/styles/app_colors.dart';
import 'package:aman_mobile/src/core/utils/constants/app_constants.dart';
import 'package:aman_mobile/src/core/utils/constants/app_icons.dart';
import 'package:aman_mobile/src/features/auth/presentation/controllers/auth_controller.dart';
import 'package:aman_mobile/src/features/auth/presentation/views/sign_in_page.dart';
import 'package:aman_mobile/src/features/store/presentation/controllers/cart_controller.dart';
import 'package:aman_mobile/src/features/store/presentation/widgets/cart/cart_bottom_sheet.dart';
import 'package:aman_mobile/src/features/store/presentation/widgets/cart/cart_tile.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CartPage extends StatefulWidget {
  const CartPage({super.key});

  @override
  State<CartPage> createState() => _CartPageState();
}

class _CartPageState extends State<CartPage> {
  final authCtlr = Get.find<AuthController>();
  final cartCtlr = Get.find<CartController>();

  @override
  void initState() {
    if (authCtlr.loggedInStatus.value) {
      cartCtlr.fetchAllCartItems();
    }
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    double h = ResponsiveHelper.getHeight(context);
    double w = ResponsiveHelper.getWidth(context);

    return Obx(
      () {
        if (!authCtlr.loggedInStatus.value) {
          return const SignInPage();
        }
        return Scaffold(
          bottomSheet: cartCtlr.cartItems.isNotEmpty
              ? CartBottomSheet(h: h, w: w)
              : null,
          appBar: CustomAppbar(
            title: 'Your Cart',
            borderLight: true,
            bgColor: AppColors.white,
            actions: cartCtlr.removedItemIds.isNotEmpty
                ? [
                    KIconButton(
                      icon: AppIcons.remove,
                      onPressed: () => cartCtlr.removeCartItems(remove: true),
                    ),
                    hSpace4
                  ]
                : [],
          ),
          body: Obx(() {
            if (cartCtlr.isLoading.value) {
              return KCircularLoading();
            }
            if (cartCtlr.cartItems.isEmpty) {
              return buildEmptyPlaceholder();
            }
            return ListView.separated(
              shrinkWrap: true,
              padding: const EdgeInsets.all(15),
              itemCount: cartCtlr.cartItems.length,
              separatorBuilder: (context, index) => vSpace24,
              itemBuilder: (context, index) {
                final product = cartCtlr.cartItems[index];
                return CartTile(product: product);
              },
            );
          }),
        );
      },
    );
  }

  Widget buildEmptyPlaceholder() {
    return Center(
      child: Text('Your Cart is Empty'),
    );
  }
}
