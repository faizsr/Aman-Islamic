import 'package:aman_mobile/src/core/common/k_icon_button.dart';
import 'package:aman_mobile/src/core/common/k_text_button.dart';
import 'package:aman_mobile/src/core/router/app_router_constants.dart';
import 'package:aman_mobile/src/core/styles/app_colors.dart';
import 'package:aman_mobile/src/core/styles/app_textstyles.dart';
import 'package:aman_mobile/src/core/utils/constants/app_constants.dart';
import 'package:aman_mobile/src/core/utils/constants/app_icons.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconify_flutter/iconify_flutter.dart';

class StorePageAppbar extends StatelessWidget implements PreferredSizeWidget {
  const StorePageAppbar({super.key});

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight + 80);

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
        preferredSize: const Size.fromHeight(40),
        child: Column(
          spacing: 4,
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 4, 12, 0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Categories',
                    style: Theme.of(context)
                        .textTheme
                        .labelLarge
                        ?.copyWith(fontFamily: sfPro),
                  ),
                  KTextButton(
                    label: 'Filter',
                    labelSmall: true,
                    icon: AppIcons.filter,
                    iconColor: AppColors.black,
                    borderColor: AppColors.lightGreen.withValues(alpha: 0.6),
                  ),
                ],
              ),
            ),
            TabBar(
              padding: EdgeInsets.zero,
              indicatorPadding: EdgeInsets.zero,
              labelPadding: const EdgeInsets.fromLTRB(16, 0, 16, 0),
              dividerHeight: 0,
              isScrollable: true,
              indicatorWeight: 1,
              labelStyle: Theme.of(context).textTheme.bodyMedium,
              unselectedLabelStyle: Theme.of(context)
                  .textTheme
                  .bodyMedium
                  ?.copyWith(color: AppColors.darkGreen.withValues(alpha: 0.6)),
              indicatorColor: AppColors.darkGreen,
              indicatorSize: TabBarIndicatorSize.label,
              tabAlignment: TabAlignment.start,
              tabs: const [
                Tab(text: 'All'),
                Tab(text: 'Prayer Accessories'),
                Tab(text: 'Islamic Attire'),
                Tab(text: 'Dhikr Counters,'),
                Tab(text: 'Hajj & Ummrah'),
                Tab(text: 'Quran'),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
