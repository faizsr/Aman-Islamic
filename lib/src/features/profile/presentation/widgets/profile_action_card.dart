import 'package:aman_mobile/src/core/common/iman_point_tile.dart';
import 'package:aman_mobile/src/core/router/app_router_constants.dart';
import 'package:aman_mobile/src/core/styles/app_colors.dart';
import 'package:aman_mobile/src/core/utils/constants/app_assets.dart';
import 'package:aman_mobile/src/core/utils/constants/app_constants.dart';
import 'package:aman_mobile/src/core/utils/constants/app_icons.dart';
import 'package:aman_mobile/src/features/auth/presentation/controllers/auth_controller.dart';
import 'package:aman_mobile/src/features/home/presentation/widgets/home/home_earn_iman_points.dart';
import 'package:aman_mobile/src/features/profile/presentation/widgets/action_tile_widget.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconify_flutter/iconify_flutter.dart';
import 'package:share_plus/share_plus.dart';
import 'package:url_launcher/url_launcher.dart';

class ProfileActionCard extends StatelessWidget {
  const ProfileActionCard({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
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
          Positioned(
            bottom: -20,
            left: -240,
            child: buildBgImage(),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(0, 16, 0, 0),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                buildImanPointsTile(context),
                buildEarnImanPointsList(context),
                buildActionTileList(context)
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget buildActionTileList(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 4),
      child: Column(
        children: [
          separator4,
          buildActionTile(
            title: 'Store',
            leading: AppIcons.store,
            onTap: () => Get.toNamed(AppRouterConstants.store),
          ),
          separator4,
          buildActionTile(
            title: 'Daily Checklist',
            leading: AppIcons.bookmark,
            onTap: () => Get.toNamed(AppRouterConstants.dailyChecklist),
          ),
          separator4,
          buildActionTile(
            title: 'Charity Donation',
            leading: AppIcons.recieveMoney,
            onTap: () => Get.toNamed(AppRouterConstants.donation),
          ),
          separator4,
          buildActionTile(
            title: 'FAQ & Feedback',
            leading: AppIcons.faq,
          ),
          separator4,
          buildActionTile(
            title: 'Rate Us',
            leading: AppIcons.thumbLike,
            iconSize: 18,
            onTap: () => launchUrl(Uri.parse(playStoreLink)),
          ),
          separator4,
          buildActionTile(
            title: 'Share & Invite Friends',
            leading: AppIcons.share,
            iconSize: 24,
            onTap: () => SharePlus.instance.share(
              ShareParams(text: 'Check out this application: $playStoreLink'),
            ),
          ),
        ],
      ),
    );
  }

  ActionTileWidget buildActionTile({
    required String title,
    required String leading,
    void Function()? onTap,
    double iconSize = 20,
  }) {
    return ActionTileWidget(
      title: title,
      leading: leading,
      onTap: onTap,
      iconSize: iconSize,
    );
  }

  HomeEarnImanPoints buildEarnImanPointsList(BuildContext context) {
    return HomeEarnImanPoints(
      lPadding: 16,
      subTitleStyle: Theme.of(context)
          .textTheme
          .labelLarge
          ?.copyWith(color: AppColors.white),
      cardBg: AppColors.darkGreen,
    );
  }

  Widget buildImanPointsTile(BuildContext context) {
    final authCtlr = Get.find<AuthController>();

    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 0, 16, 0),
      child: Column(
        children: [
          Row(
            children: [
              Iconify(
                AppIcons.wallet,
                size: 22,
                color: AppColors.darkGreen,
              ),
              hSpace8,
              Text(
                'Iman Points',
                style: Theme.of(context)
                    .textTheme
                    .labelLarge
                    ?.copyWith(color: AppColors.white, height: 1),
              ),
              const Spacer(),
              Obx(() {
                bool isLoggedIn = authCtlr.loggedInStatus.value;
                return ImanPointCard(
                  value: 0,
                  isLoggedIn: isLoggedIn,
                  showClickArrow: true,
                );
              }),
            ],
          ),
          vSpace12,
          separator4,
          vSpace12,
        ],
      ),
    );
  }

  Transform buildBgImage() {
    return Transform.flip(
      flipY: true,
      child: Transform.scale(
        scale: 1.8,
        child: Opacity(
          opacity: 0.4,
          child: Image.asset(
            width: 400,
            AppAssets.artBoard,
            fit: BoxFit.cover,
          ),
        ),
      ),
    );
  }
}
