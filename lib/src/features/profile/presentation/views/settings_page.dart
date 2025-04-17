import 'package:aman_mobile/src/core/common/custom_appbar.dart';
import 'package:aman_mobile/src/core/router/app_router_constants.dart';
import 'package:aman_mobile/src/core/utils/constants/app_icons.dart';
import 'package:aman_mobile/src/features/auth/presentation/controllers/auth_controller.dart';
import 'package:aman_mobile/src/features/home/presentation/controllers/prayer_times_controller.dart';
import 'package:aman_mobile/src/features/home/presentation/controllers/reward_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconify_flutter/iconify_flutter.dart';

class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppbar(
        title: 'Settings',
        borderLight: true,
        centerTitle: true,
        bgColor: Theme.of(context).primaryColor,
      ),
      body: Column(
        children: [
          buildListTile(
            context: context,
            icon: AppIcons.brush,
            title: 'Theme',
            onTap: () => Get.toNamed(AppRouterConstants.theme),
          ),
          buildListTile(
            context: context,
            icon: AppIcons.privacy,
            title: 'Privacy & Policy',
            onTap: () => Get.toNamed(AppRouterConstants.privacyPolicy),
          ),
          buildListTile(
            context: context,
            icon: AppIcons.terms,
            title: 'Terms & Conditions',
            onTap: () => Get.toNamed(AppRouterConstants.termsAndConditions),
          ),
          buildLogoutBtn(context),
        ],
      ),
    );
  }

  ListTile buildListTile({
    required BuildContext context,
    required String icon,
    required String title,
    void Function()? onTap,
  }) {
    return ListTile(
      leading: Iconify(
        icon,
        size: 20,
        color: Theme.of(context).textTheme.labelLarge!.color,
      ),
      minLeadingWidth: 20,
      title: Text(title),
      titleTextStyle: Theme.of(context).textTheme.labelLarge,
      trailing: Iconify(
        AppIcons.arrowRightIos,
        color: Theme.of(context).textTheme.labelLarge!.color,
      ),
      onTap: onTap,
    );
  }

  buildLogoutBtn(BuildContext context) {
    final authCtlr = Get.find<AuthController>();
    final rewardCtlr = Get.find<RewardController>();
    final prayerTimesCtlr = Get.find<PrayerTimesController>();
    return Obx(
      () {
        if (authCtlr.loggedInStatus.value) {
          return buildListTile(
            context: context,
            icon: AppIcons.logout,
            title: 'Logout',
            onTap: () {
              authCtlr.logout();
              prayerTimesCtlr.getTodaysCalendar(true);
              rewardCtlr.disconnectSocket();
              rewardCtlr.disposeValues();
              Get.back();
            },
          );
        }
        return SizedBox.shrink();
      },
    );
  }
}
