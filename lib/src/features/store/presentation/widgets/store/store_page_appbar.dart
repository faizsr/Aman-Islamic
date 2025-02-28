import 'package:aman_mobile/src/core/common/k_icon_button.dart';
import 'package:aman_mobile/src/core/common/k_text_button.dart';
import 'package:aman_mobile/src/core/router/app_router_constants.dart';
import 'package:aman_mobile/src/core/styles/app_colors.dart';
import 'package:aman_mobile/src/core/styles/app_textstyles.dart';
import 'package:aman_mobile/src/core/utils/constants/app_constants.dart';
import 'package:aman_mobile/src/core/utils/constants/app_icons.dart';
import 'package:aman_mobile/src/features/store/presentation/widgets/store/sortby_bottom_sheet.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconify_flutter/iconify_flutter.dart';

class StorePageAppbar extends StatelessWidget implements PreferredSizeWidget {
  const StorePageAppbar({super.key});

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight + 40);

  @override
  Widget build(BuildContext context) {
    return AppBar(
      toolbarHeight: kToolbarHeight,
      backgroundColor: AppColors.white,
      title: Text(
        'Store',
        style: AppTextstyles.subTitleLg.copyWith(
          fontWeight: FontWeight.w500,
        ),
      ),
      leading: IconButton(
        onPressed: () => Get.back(),
        icon: Iconify(
          AppIcons.arrowLeft,
          size: 14,
          color: AppColors.black,
        ),
      ),
      centerTitle: true,
      actions: [
        KIconButton(
          icon: AppIcons.search,
          iconSize: 22,
          color: AppColors.black,
          onPressed: () {
            Get.toNamed(AppRouterConstants.productSearch);
          },
        ),
        hSpace4,
        KIconButton(
          icon: AppIcons.bag,
          iconSize: 22,
          color: AppColors.black,
          onPressed: () {
            Get.toNamed(AppRouterConstants.cart);
          },
        ),
        hSpace4,
        KIconButton(
          icon: AppIcons.orderTruck,
          iconSize: 22,
          color: AppColors.black,
          onPressed: () {
            Get.toNamed(AppRouterConstants.orders);
          },
        ),
        hSpace4,
      ],
      bottom: PreferredSize(
        preferredSize: const Size.fromHeight(0),
        child: Column(
          spacing: 4,
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 4, 12, 0),
              child: Row(
                children: [
                  Text(
                    'Islamic Essentials',
                    style: Theme.of(context)
                        .textTheme
                        .labelLarge
                        ?.copyWith(fontFamily: sfPro),
                  ),
                  Spacer(),
                  KTextButton(
                    label: 'Sort By',
                    labelSmall: true,
                    iconColor: AppColors.black,
                    padding: EdgeInsets.fromLTRB(10, 6, 10, 6),
                    borderColor: AppColors.green.withValues(alpha: 0.2),
                    onPressed: () {
                      Get.bottomSheet(SortbyBottomSheet());
                    },
                  ),
                  hSpace12,
                  KTextButton(
                    label: 'Filter',
                    icon: AppIcons.filter,
                    labelSmall: true,
                    iconColor: AppColors.black,
                    padding: EdgeInsets.fromLTRB(10, 6, 10, 6),
                    borderColor: AppColors.green.withValues(alpha: 0.2),
                    onPressed: () {
                      Get.toNamed(AppRouterConstants.productFilter);
                    },
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
