import 'package:aman_mobile/src/core/common/iman_point_tile.dart';
import 'package:aman_mobile/src/core/common/k_icon_button.dart';
import 'package:aman_mobile/src/core/styles/app_colors.dart';
import 'package:aman_mobile/src/core/styles/app_textstyles.dart';
import 'package:aman_mobile/src/core/utils/constants/app_assets.dart';
import 'package:aman_mobile/src/core/utils/constants/app_constants.dart';
import 'package:aman_mobile/src/core/utils/constants/app_icons.dart';
import 'package:aman_mobile/src/features/auth/presentation/controllers/auth_controller.dart';
import 'package:aman_mobile/src/features/profile/presentation/controllers/user_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class DailyChecklistAppbar extends StatelessWidget {
  const DailyChecklistAppbar({
    super.key,
    required this.h,
  });

  final double h;

  @override
  Widget build(BuildContext context) {
    final authCtlr = Get.find<AuthController>();

    return SizedBox(
      width: double.infinity,
      child: Stack(
        children: [
          Positioned.fill(
            child: Image.asset(
              AppAssets.dailyChecklist,
              fit: BoxFit.cover,
            ),
          ),
          buildAppbar(context),
          buildCenterTitle(context),
          Positioned(
            right: 20,
            bottom: 40,
            child: Obx(() {
              bool isLoggedIn = authCtlr.loggedInStatus.value;

              return ImanPointCard(
                isLoggedIn: isLoggedIn,
                decoration: true,
                radius: 20,
                showClickArrow: true,
              );
            }),
          ),
          Align(
            alignment: Alignment.bottomCenter,
            child: Container(
              height: 20,
              decoration: BoxDecoration(
                color: Theme.of(context).primaryColor,
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(40),
                  topRight: Radius.circular(40),
                ),
              ),
            ),
          )
        ],
      ),
    );
  }

  Widget buildCenterTitle(BuildContext context) {
    final userCtlr = Get.find<UserController>();

    return Align(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          vSpace20,
          Obx(() {
            var totalPoints = userCtlr.reward.value.totalPointsForToday;
            return Text(
              '$totalPoints Iman Points Earned Today!',
              style: AppTextstyles.subTitlemd.copyWith(
                  color: AppColors.white, fontWeight: FontWeight.w500),
            );
          }),
          Text(
            'Complete Your Daily Deeds',
            style: Theme.of(context)
                .textTheme
                .bodyMedium
                ?.copyWith(color: AppColors.white.withValues(alpha: 0.6)),
          ),
        ],
      ),
    );
  }

  AppBar buildAppbar(BuildContext context) {
    return AppBar(
      backgroundColor: AppColors.transparent,
      leading: KIconButton(
        icon: AppIcons.arrowLeft,
        color: AppColors.white,
        iconSize: 14,
        onPressed: () => Get.back(),
      ),
      centerTitle: true,
      title: Text(
        'Daily Checklist',
        style: Theme.of(context)
            .textTheme
            .labelLarge
            ?.copyWith(color: AppColors.white),
      ),
    );
  }
}
