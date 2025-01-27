import 'package:aman_mobile/src/core/common/k_icon_button.dart';
import 'package:aman_mobile/src/core/common/k_text_button.dart';
import 'package:aman_mobile/src/core/helper/responsive_helper.dart';
import 'package:aman_mobile/src/core/styles/app_colors.dart';
import 'package:aman_mobile/src/core/styles/app_textstyles.dart';
import 'package:aman_mobile/src/core/utils/constants/app_constants.dart';
import 'package:aman_mobile/src/core/utils/constants/app_icons.dart';
import 'package:aman_mobile/src/features/profile/presentation/widgets/action_tile_widget.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ProductDetailPage extends StatelessWidget {
  const ProductDetailPage({super.key});

  @override
  Widget build(BuildContext context) {
    double h = ResponsiveHelper.getHeight(context);
    double w = ResponsiveHelper.getWidth(context);

    return Scaffold(
      appBar: AppBar(toolbarHeight: 0, backgroundColor: AppColors.white),
      body: MediaQuery.removePadding(
        context: context,
        removeTop: true,
        child: Stack(
          children: [
            ListView(
              children: [
                Padding(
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
                      vSpace12,
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            'Umrah Abaya',
                            style: Theme.of(context).textTheme.titleMedium,
                          ),
                          Text('AED 36', style: AppTextstyles.subTitleLg),
                        ],
                      ),
                      vSpace16,
                      Text(
                        'Item description',
                        style: Theme.of(context).textTheme.titleSmall?.copyWith(
                            color: AppColors.black.withValues(alpha: 0.6),
                            fontFamily: sfPro),
                      ),
                      vSpace8,
                      Text(
                        'Lorem Ipsum dolor sit amet,consectetur adipisicing elit, sed doeiusmod tempor incididunt ut laboreet dolore. Ut enim adminim veniam, quis nostrudexercitation ullamco laboris nisi utaliquip ex ea commodo conse.',
                        style: Theme.of(context)
                            .textTheme
                            .bodySmall
                            ?.copyWith(fontFamily: sfPro),
                      ),
                      vSpace8,
                      Text(
                        'View More',
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                            color: AppColors.black.withValues(alpha: 0.4),
                            decoration: TextDecoration.underline,
                            decorationColor:
                                AppColors.black.withValues(alpha: 0.4),
                            fontFamily: sfPro),
                      ),
                      vSpace16,
                      Row(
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
                      ),
                      vSpace12,
                      Row(
                        children: [
                          Container(
                            height: 50,
                            width: 50,
                            decoration: BoxDecoration(
                              color: AppColors.lightGreen,
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: KIconButton(
                              icon: AppIcons.bag,
                              color: AppColors.white,
                              onPressed: () {},
                            ),
                          ),
                          hSpace8,
                          hSpace2,
                          Expanded(
                            child: SizedBox(
                              height: 50,
                              child: KTextButton(
                                label: 'Buy Now',
                                borderRadius: 10,
                                bgColor: AppColors.green,
                              ),
                            ),
                          )
                        ],
                      )
                    ],
                  ),
                ),
                ActionTileWidget(
                  title: 'Specifications',
                  titleClr: AppColors.black.withValues(alpha: 0.6),
                  tBorder: true,
                  hPadding: 16,
                  titleBold: true,
                ),
                ActionTileWidget(
                  title: 'View Offers',
                  titleClr: AppColors.black.withValues(alpha: 0.6),
                  tBorder: true,
                  hPadding: 16,
                  titleBold: true,
                ),
                ActionTileWidget(
                  title: 'Return Policy',
                  titleClr: AppColors.black.withValues(alpha: 0.6),
                  tBorder: true,
                  titleBold: true,
                  hPadding: 16,
                  trailingText: 'No Returns',
                ),
                ActionTileWidget(
                  title: 'Est. delivery',
                  titleClr: AppColors.black.withValues(alpha: 0.6),
                  titleBold: true,
                  tBorder: true,
                  hPadding: 16,
                  trailingText: 'Min. 7 working days',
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
            Positioned(
              top: 30,
              right: 30,
              child: KIconButton(
                bgColor: AppColors.white.withValues(alpha: 0.5),
                icon: AppIcons.bookmark,
                onPressed: () {},
                iconSize: 20,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
