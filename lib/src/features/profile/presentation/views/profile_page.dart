import 'package:aman_mobile/src/core/router/app_router_constants.dart';
import 'package:aman_mobile/src/core/styles/app_colors.dart';
import 'package:aman_mobile/src/core/utils/constants/app_constants.dart';
import 'package:aman_mobile/src/core/utils/constants/app_icons.dart';
import 'package:aman_mobile/src/features/auth/presentation/controllers/auth_controller.dart';
import 'package:aman_mobile/src/features/home/presentation/controllers/home_controller.dart';
import 'package:aman_mobile/src/features/home/presentation/controllers/prayer_times_controller.dart';
import 'package:aman_mobile/src/features/home/presentation/controllers/reward_controller.dart';
import 'package:aman_mobile/src/features/profile/presentation/widgets/action_tile_widget.dart';
import 'package:aman_mobile/src/features/profile/presentation/widgets/profile_action_card.dart';
import 'package:aman_mobile/src/features/profile/presentation/widgets/profile_header_card.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(toolbarHeight: 0),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            const ProfileHeaderCard(),
            vSpace16,
            const ProfileActionCard(),
            vSpace16,
            buildLogoutAndSettingsTile(context),
            vSpace16,
          ],
        ),
      ),
    );
  }

  Widget buildLogoutAndSettingsTile(BuildContext context) {
    final authCtlr = Get.find<AuthController>();
    final homeCtlr = Get.find<HomeController>();

    return Obx(() {
      final noti = homeCtlr.notificationEnabled.value;
      final loc = homeCtlr.locationEnabled.value;
      final count = !noti && !loc
          ? '2'
          : !noti || !loc
              ? '1'
              : '';
      return Container(
        padding: EdgeInsets.fromLTRB(16, 0, 16, 0),
        decoration: BoxDecoration(
          color: AppColors.lightGreen,
          borderRadius: BorderRadius.circular(10),
        ),
        child: Column(
          children: [
            ActionTileWidget(
              leading: AppIcons.settings,
              title: 'Settings',
              vPadding: 12,
              enableBg: false,
              onTap: () => Get.toNamed(AppRouterConstants.settings),
              warningCount: count,
            ),
            if (authCtlr.loggedInStatus.value) ...[
              separator4,
              ActionTileWidget(
                leading: AppIcons.logout,
                title: 'Logout',
                vPadding: 12,
                enableBg: false,
                onTap: onLogoutPressed,
              ),
            ]
          ],
        ),
      );
    });
  }

  void onLogoutPressed() {
    final authCtlr = Get.find<AuthController>();
    final rewardCtlr = Get.find<RewardController>();
    final prayerTimesCtlr = Get.find<PrayerTimesController>();

    authCtlr.logout();
    prayerTimesCtlr.getTodaysCalendar(true);
    rewardCtlr.disconnectSocket();
    rewardCtlr.disposeValues();
  }
}
