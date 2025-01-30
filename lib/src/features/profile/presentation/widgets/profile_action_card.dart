import 'package:aman_mobile/src/core/router/app_router_constants.dart';
import 'package:aman_mobile/src/core/styles/app_colors.dart';
import 'package:aman_mobile/src/core/utils/constants/app_assets.dart';
import 'package:aman_mobile/src/core/utils/constants/app_constants.dart';
import 'package:aman_mobile/src/core/utils/constants/app_icons.dart';
import 'package:aman_mobile/src/features/home/presentation/widgets/home/home_earn_iman_points.dart';
import 'package:aman_mobile/src/features/profile/presentation/widgets/action_tile_widget.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconify_flutter/iconify_flutter.dart';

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
          ActionTileWidget(
            title: 'Store',
            leading: AppIcons.store,
            onTap: () => Get.toNamed(AppRouterConstants.store),
          ),
          separator4,
          ActionTileWidget(
            title: 'Saved Items',
            leading: AppIcons.bookmark,
          ),
          separator4,
          ActionTileWidget(
            title: 'Charity Donation',
            leading: AppIcons.recieveMoney,
          ),
          separator4,
          ActionTileWidget(
            title: 'FAQ & Feedback',
            leading: AppIcons.faq,
          ),
          separator4,
          ActionTileWidget(
            title: 'Rate Us',
            leading: AppIcons.thumbLike,
            iconSize: 18,
          ),
          separator4,
          ActionTileWidget(
            title: 'Share & Invite Friends',
            leading: AppIcons.share,
            iconSize: 24,
          ),
        ],
      ),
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
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 0, 16, 0),
      child: Column(
        children: [
          Row(
            children: [
              Iconify(
                AppIcons.wallet,
                size: 20,
                color: AppColors.darkGreen,
              ),
              hSpace8,
              Text(
                'Iman Points',
                style: Theme.of(context)
                    .textTheme
                    .labelLarge
                    ?.copyWith(color: AppColors.white),
              ),
              const Spacer(),
              Image.asset(
                AppAssets.pointCoin,
                width: 16,
              ),
              hSpace8,
              Text(
                '0.00',
                style: Theme.of(context)
                    .textTheme
                    .labelLarge
                    ?.copyWith(color: AppColors.white),
              ),
              Iconify(AppIcons.arrowRightIos)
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
