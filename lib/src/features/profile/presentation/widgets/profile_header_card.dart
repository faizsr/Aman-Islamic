import 'package:aman_mobile/src/core/common/k_popup_menu_button.dart';
import 'package:aman_mobile/src/core/common/k_rich_text.dart';
import 'package:aman_mobile/src/core/router/app_router_constants.dart';
import 'package:aman_mobile/src/core/styles/app_colors.dart';
import 'package:aman_mobile/src/core/utils/constants/app_assets.dart';
import 'package:aman_mobile/src/core/utils/constants/app_constants.dart';
import 'package:aman_mobile/src/core/utils/constants/app_icons.dart';
import 'package:aman_mobile/src/features/auth/data/models/user_model.dart';
import 'package:aman_mobile/src/features/auth/presentation/controllers/auth_controller.dart';
import 'package:aman_mobile/src/features/home/presentation/controllers/prayer_times_controller.dart';
import 'package:aman_mobile/src/features/home/presentation/controllers/reward_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconify_flutter/iconify_flutter.dart';
import 'package:intl/intl.dart';

class ProfileHeaderCard extends StatelessWidget {
  const ProfileHeaderCard({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final authCtlr = Get.find<AuthController>();
    final rewardCtlr = Get.find<RewardController>();
    final prayerTimesCtlr = Get.find<PrayerTimesController>();

    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [AppColors.green, AppColors.lightGreen],
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
        ),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Stack(
        children: [
          Positioned.fill(
            top: -20,
            left: 150,
            right: -150,
            child: Transform.scale(
              scale: 1.2,
              child: Opacity(
                opacity: 0.4,
                child: Image.asset(
                  AppAssets.artBoard,
                  fit: BoxFit.cover,
                ),
              ),
            ),
          ),
          Obx(() {
            bool isLoggedIn = authCtlr.loggedInStatus.value;
            UserModel user = authCtlr.user.value;
            var joinedDate = DateFormat('dd MMM yyyy')
                .format(user.createdAt ?? DateTime.now());
            return Padding(
              padding: const EdgeInsets.all(12),
              child: Row(
                children: [
                  Container(
                    height: 55,
                    width: 55,
                    decoration: BoxDecoration(
                      color: AppColors.white,
                      shape: BoxShape.circle,
                      // image: isLoggedIn
                      //     ? DecorationImage(
                      //         image: AssetImage(AppAssets.profile),
                      //       )
                      //     : null,
                    ),
                    child: Iconify(AppIcons.userPlaceholder),
                  ),
                  hSpace12,
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      KRichText(
                        text1: 'Salaam, ',
                        text2: isLoggedIn
                            ? user.name.capitalize ?? ''
                            : 'tap to Log in',
                        disableUnderline: true,
                        textStyle: Theme.of(context)
                            .textTheme
                            .titleMedium
                            ?.copyWith(color: AppColors.white),
                        onTap: () {
                          Get.toNamed(AppRouterConstants.signInEmail);
                        },
                      ),
                      vSpace2,
                      Text(
                        isLoggedIn
                            ? 'Member since $joinedDate'
                            : 'Register for a personalised experience',
                        style: Theme.of(context).textTheme.labelSmall?.copyWith(
                            fontFamily: sfPro,
                            color: AppColors.white.withValues(alpha: 0.6)),
                      )
                    ],
                  ),
                  const Spacer(),
                ],
              ),
            );
          }),
          Obx(() {
            if (authCtlr.loggedInStatus.isTrue) {
              return Align(
                alignment: Alignment.topRight,
                child: KPopupMenuButton(
                  choices: ['Logout'],
                  onSelected: (value) {
                    if (value == 'Logout') {
                      authCtlr.logout();
                      prayerTimesCtlr.getTodaysCalendar(true);
                      rewardCtlr.disconnectSocket();
                      rewardCtlr.disposeValues();
                    }
                  },
                ),
              );
            }
            return SizedBox.shrink();
          })
        ],
      ),
    );
  }
}
