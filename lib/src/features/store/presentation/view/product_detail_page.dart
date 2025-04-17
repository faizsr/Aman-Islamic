import 'package:aman_mobile/src/core/common/k_icon_button.dart';
import 'package:aman_mobile/src/core/common/k_text_button.dart';
import 'package:aman_mobile/src/core/common/loading_skelton.dart';
import 'package:aman_mobile/src/core/common/network_image_with_loader.dart';
import 'package:aman_mobile/src/core/common/shimmer_animate.dart';
import 'package:aman_mobile/src/core/helper/responsive_helper.dart';
import 'package:aman_mobile/src/core/router/app_router_constants.dart';
import 'package:aman_mobile/src/core/styles/app_colors.dart';
import 'package:aman_mobile/src/core/styles/app_textstyles.dart';
import 'package:aman_mobile/src/core/utils/constants/app_constants.dart';
import 'package:aman_mobile/src/core/utils/constants/app_icons.dart';
import 'package:aman_mobile/src/features/auth/presentation/controllers/auth_controller.dart';
import 'package:aman_mobile/src/features/profile/presentation/widgets/action_tile_widget.dart';
import 'package:aman_mobile/src/features/store/data/models/product_model.dart';
import 'package:aman_mobile/src/features/store/presentation/controllers/cart_controller.dart';
import 'package:aman_mobile/src/features/store/presentation/controllers/product_controller.dart';
import 'package:aman_mobile/src/features/store/presentation/widgets/store/product_description_text.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ProductDetailPage extends StatefulWidget {
  const ProductDetailPage({super.key});

  @override
  State<ProductDetailPage> createState() => _ProductDetailPageState();
}

class _ProductDetailPageState extends State<ProductDetailPage> {
  final productCtlr = Get.find<ProductController>();
  final cartCtlr = Get.find<CartController>();
  final authCtlr = Get.find<AuthController>();
  final arguments = Get.arguments;
  bool contains = false;

  @override
  void initState() {
    final productId = arguments['productId'];
    productCtlr.fetchProduct(productId);
    cartCtlr.fetchAllCartItems();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    double h = ResponsiveHelper.getHeight(context);
    double w = ResponsiveHelper.getWidth(context);

    return Scaffold(
      appBar: AppBar(toolbarHeight: 0),
      body: MediaQuery.removePadding(
        context: context,
        removeTop: true,
        child: Obx(() {
          final product = productCtlr.product.value;
          return Stack(
            children: [
              if (productCtlr.isSingleLoading.value) ...[
                buildLoading(w, h),
              ] else if (productCtlr.product.value != null)
                ListView(
                  children: [
                    Padding(
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          buildProductImage(w, h, product!),
                          vSpace12,
                          buildNameAndPrice(product, context),
                          vSpace16,
                          ProductDescriptionText(product: product),
                          vSpace16,
                          // buildQuantityTile(context),
                          // vSpace12,
                          buildActionBtns(product)
                        ],
                      ),
                    ),
                    ActionTileWidget(
                      title: 'Return Policy',
                      tBorder: true,
                      titleBold: true,
                      hPadding: 16,
                      trailingText: 'No Returns',
                      titleClr: Theme.of(context)
                          .textTheme
                          .labelLarge!
                          .color!
                          .withValues(alpha: 0.7),
                    ),
                    ActionTileWidget(
                      title: 'Est. delivery',
                      titleBold: true,
                      tBorder: true,
                      hPadding: 16,
                      trailingText: 'Min. 7 working days',
                      titleClr: Theme.of(context)
                          .textTheme
                          .labelLarge!
                          .color!
                          .withValues(alpha: 0.7),
                    ),
                    vSpace20,
                  ],
                ),
              Positioned(
                top: 30,
                left: 30,
                child: KIconButton(
                  bgColor: AppColors.white.withValues(alpha: 0.5),
                  icon: AppIcons.arrowLeft,
                  onPressed: () => Get.back(),
                  iconSize: 14,
                ),
              ),
            ],
          );
        }),
      ),
    );
  }

  Row buildNameAndPrice(ProductModel product, BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Expanded(
          child: Text(
            product.name,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: Theme.of(context).textTheme.titleMedium,
          ),
        ),
        hSpace12,
        Text(
          'AED ${product.price}',
          style: AppTextstyles.subTitleLg
              .copyWith(color: Theme.of(context).colorScheme.onPrimary),
        ),
      ],
    );
  }

  Widget buildActionBtns(ProductModel product) {
    return Obx(() {
      if (cartCtlr.cartItemIds.isNotEmpty) {
        for (var id in cartCtlr.cartItemIds) {
          if (id == product.id) contains = true;
        }
      } else {
        contains = false;
      }
      return Row(
        children: [
          Expanded(
            child: SizedBox(
              height: 45,
              child: KTextButton(
                label: contains ? 'Go to Cart' : 'Add to Cart',
                borderRadius: 10,
                bgColor: AppColors.green,
                isLoading: cartCtlr.isBtnLoading.value,
                onPressed: () {
                  if (!authCtlr.loggedInStatus.value) {
                    Get.toNamed(AppRouterConstants.signInEmail);
                  }
                  if (contains) {
                    Get.toNamed(AppRouterConstants.cart);
                  } else {
                    contains = true;
                    setState(() {});
                    cartCtlr.addToCart(product.id);
                  }
                },
              ),
            ),
          )
        ],
      );
    });
  }

  Row buildQuantityTile(BuildContext context) {
    return Row(
      children: [
        Text(
          'Quantity',
          style: Theme.of(context)
              .textTheme
              .titleSmall
              ?.copyWith(fontFamily: sfPro),
        ),
        const Spacer(),
        KIconButton(
          icon: AppIcons.minus,
          iconSize: 20,
          onPressed: () {},
          bgColor: AppColors.black.withValues(alpha: 0.05),
        ),
        hSpace12,
        const Text('1'),
        hSpace12,
        KIconButton(
          icon: AppIcons.plus,
          iconSize: 20,
          onPressed: () {},
          bgColor: AppColors.black.withValues(alpha: 0.05),
        ),
      ],
    );
  }

  Container buildProductImage(double w, double h, ProductModel product) {
    return Container(
      width: w,
      height: h / 2,
      decoration: BoxDecoration(
        color: AppColors.lightGreen.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(16),
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(16),
        child: PageView.builder(
          itemCount: product.images.length,
          itemBuilder: (context, index) {
            return NetworkImageWithLoader(
              product.images[index],
              fit: BoxFit.cover,
            );
          },
        ),
      ),
    );
  }

  ShimmerAnimate buildLoading(double w, double h) {
    return ShimmerAnimate(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: w,
              height: h / 2,
              decoration: BoxDecoration(
                color: AppColors.lightGreen.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(16),
              ),
            ),
            vSpace16,
            Row(
              children: [
                Expanded(flex: 3, child: LoadingSkelton(height: 24)),
                hSpace20,
                Expanded(child: LoadingSkelton(height: 24)),
              ],
            ),
            vSpace24,
            LoadingSkelton(width: w / 2),
            vSpace12,
            LoadingSkelton(),
            vSpace12,
            LoadingSkelton(),
            vSpace12,
            LoadingSkelton(),
          ],
        ),
      ),
    );
  }
}
