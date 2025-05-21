import 'package:aman_mobile/src/core/navigation/views/bottom_nav_page.dart';
import 'package:aman_mobile/src/core/router/app_router_constants.dart';
import 'package:aman_mobile/src/core/styles/app_colors.dart';
import 'package:aman_mobile/src/core/utils/constants/app_assets.dart';
import 'package:aman_mobile/src/core/utils/constants/app_constants.dart';
import 'package:aman_mobile/src/core/utils/constants/app_icons.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconify_flutter/iconify_flutter.dart';

class BottomNav extends StatelessWidget {
  const BottomNav({super.key});

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder(
      valueListenable: indexChangeNotifier,
      builder: (context, int newIndex, _) {
        return Container(
          decoration: BoxDecoration(color: Theme.of(context).primaryColor),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              kIconButton(
                index: 0,
                text: 'Home',
                context: context,
                filledIcon: AppIcons.homeFilled,
              ),
              kIconButton(
                index: 1,
                text: 'Prayer',
                context: context,
                filledIcon: AppIcons.prayerFilled,
              ),
              kIconButton(
                index: 2,
                text: 'Quran',
                context: context,
                filledIcon: AppIcons.quranFilled,
              ),
              kIconButton(
                index: 3,
                text: 'Profile',
                context: context,
                filledIcon: AppIcons.profileFilled,
                iconSize: 22,
              ),
              kIconButton(
                index: 4,
                text: 'AI Chat',
                context: context,
                filledIcon: AppAssets.aiChatBot,
                isImage: true,
                iconSize: 22,
                onTap: () => Get.toNamed(AppRouterConstants.aiChatBot),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget kIconButton({
    required int index,
    required BuildContext context,
    required String text,
    required String filledIcon,
    bool isImage = false,
    double iconSize = 24,
    void Function()? onTap,
  }) {
    final selected = indexChangeNotifier.value == index;

    return GestureDetector(
      onTap: onTap ?? () => indexChangeNotifier.value = index,
      child: AnimatedContainer(
        color: Theme.of(context).primaryColor,
        duration: const Duration(milliseconds: 250),
        padding: const EdgeInsets.fromLTRB(8, 0, 8, 8),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            AnimatedContainer(
              duration: const Duration(milliseconds: 300),
              height: 3,
              width: selected ? 35 : 0,
              decoration: BoxDecoration(
                color: Theme.of(context).indicatorColor,
                borderRadius: BorderRadius.circular(20),
              ),
            ),
            vSpace4,
            vSpace2,
            SizedBox(
              height: 24,
              child: isImage
                  ? Image.asset(filledIcon)
                  : Iconify(filledIcon, size: iconSize),
            ),
            vSpace4,
            Text(
              text,
              style: Theme.of(context)
                  .textTheme
                  .labelMedium
                  ?.copyWith(color: AppColors.green),
            ),
          ],
        ),
      ),
    );
  }
}
