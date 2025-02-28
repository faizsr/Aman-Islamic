import 'package:aman_mobile/src/core/router/app_router_constants.dart';
import 'package:aman_mobile/src/core/styles/app_colors.dart';
import 'package:aman_mobile/src/core/utils/constants/app_assets.dart';
import 'package:aman_mobile/src/core/utils/constants/app_constants.dart';
import 'package:aman_mobile/src/core/utils/constants/app_icons.dart';
import 'package:aman_mobile/src/features/auth/presentation/controllers/auth_controller.dart';
import 'package:aman_mobile/src/features/home/presentation/controllers/reward_controller.dart';
import 'package:iconify_flutter/iconify_flutter.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class HomeHeader extends StatelessWidget {
  const HomeHeader({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [AppColors.lightGreen, AppColors.green],
        ),
        border: Border.all(color: AppColors.lightGreen),
        borderRadius: BorderRadius.circular(70),
      ),
      child: Stack(
        children: [
          Positioned.fill(
            child: Opacity(
              opacity: 0.3,
              child: Image.asset(
                AppAssets.artBoard,
                fit: BoxFit.cover,
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(12, 4, 4, 4),
            child: Row(
              children: [
                Image.asset(
                  AppAssets.amanLogo,
                  width: 30,
                ),
                const Spacer(),
                buildUserTile(context)
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget buildUserTile(BuildContext context) {
    final authCtlr = Get.find<AuthController>();
    final rewardCtlr = Get.find<RewardController>();
    return Obx(() {
      bool isLoggedIn = authCtlr.loggedInStatus.value;
      num totalPoints = rewardCtlr.totalPoints.value;
      return Container(
        decoration: BoxDecoration(
          border: Border.all(
            color: AppColors.white.withValues(alpha: 0.3),
          ),
          borderRadius: BorderRadius.circular(70),
        ),
        child: Row(
          children: [
            if (isLoggedIn) ...[
              hSpace12,
              Image.asset(
                AppAssets.pointCoin,
                width: 16,
              ),
              hSpace8,
              Text(
                '$totalPoints',
                style: Theme.of(context)
                    .textTheme
                    .labelLarge
                    ?.copyWith(color: AppColors.white),
              ),
              hSpace8,
            ],
            // if (!isLoggedIn) ...[
            //   hSpace12,
            //   GestureDetector(
            //     onTap: () {
            //       if (!isLoggedIn) {
            //         Get.toNamed(AppRouterConstants.signInEmail);
            //       }
            //     },
            //     child: Text(
            //       'Tap to Login!',
            //       style: Theme.of(context)
            //           .textTheme
            //           .labelLarge
            //           ?.copyWith(color: AppColors.white),
            //     ),
            //   ),
            //   hSpace8,
            // ],
            GestureDetector(
              onTap: () {
                if (!isLoggedIn) {
                  Get.toNamed(AppRouterConstants.signInEmail);
                }
              },
              child: Container(
                height: 36,
                width: 36,
                margin: const EdgeInsets.all(2),
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  // image: isLoggedIn
                  //     ? DecorationImage(image: AssetImage(AppAssets.profile))
                  //     : null,
                ),
                child: Iconify(AppIcons.userPlaceholder),
              ),
            ),
          ],
        ),
      );
    });
  }
}
