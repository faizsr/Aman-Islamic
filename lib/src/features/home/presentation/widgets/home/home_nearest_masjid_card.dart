import 'dart:math';

import 'package:aman_mobile/src/core/common/loading_skelton.dart';
import 'package:aman_mobile/src/core/common/shimmer_animate.dart';
import 'package:aman_mobile/src/core/helper/location_helper.dart';
import 'package:aman_mobile/src/core/helper/responsive_helper.dart';
import 'package:aman_mobile/src/core/router/app_router_constants.dart';
import 'package:aman_mobile/src/core/styles/app_colors.dart';
import 'package:aman_mobile/src/core/utils/constants/app_assets.dart';
import 'package:aman_mobile/src/core/utils/constants/app_constants.dart';
import 'package:aman_mobile/src/core/utils/constants/app_icons.dart';
import 'package:aman_mobile/src/features/home/presentation/controllers/home_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconify_flutter/iconify_flutter.dart';

class HomeNearestMasjidCard extends StatelessWidget {
  const HomeNearestMasjidCard({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [AppColors.green, AppColors.lightGreen],
        ),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Stack(
        children: [
          buildBackground(),
          Positioned(
            right: -60,
            bottom: -16,
            child: Image.asset(
              AppAssets.mosque2,
              height: 130,
              color: AppColors.green,
            ),
          ),
          GestureDetector(
            onTap: () {
              Get.toNamed(AppRouterConstants.masjidLocator);
            },
            child: Container(
              color: AppColors.transparent,
              padding: EdgeInsets.fromLTRB(16, 16, 16, 12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Nearest Masjid',
                    style: Theme.of(context).textTheme.labelLarge?.copyWith(
                        color: AppColors.white.withValues(alpha: 0.6),
                        decoration: TextDecoration.underline),
                  ),
                  vSpace8,
                  buildLocationTile(context),
                  vSpace12,
                  buildMoreTile()
                ],
              ),
            ),
          )
        ],
      ),
    );
  }

  Widget buildLocationTile(BuildContext context) {
    final homeCtlr = Get.find<HomeController>();
    double w = ResponsiveHelper.getWidth(context);

    return Obx(() {
      if (homeCtlr.mosqueLoading.value) {
        return ShimmerAnimate(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              LoadingSkelton(
                color: AppColors.lightGreen.withValues(alpha: 0.4),
                width: w / 2,
              ),
              vSpace8,
              LoadingSkelton(
                color: AppColors.lightGreen.withValues(alpha: 0.4),
                width: w / 4,
              ),
            ],
          ),
        );
      }

      final mosque = homeCtlr.nearestMosque.value;
      final distance = calculateDistance(
        mosque.latitude,
        mosque.longitude,
      );

      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            mosque.name,
            style: Theme.of(context)
                .textTheme
                .bodyLarge
                ?.copyWith(color: AppColors.white, fontWeight: FontWeight.w500),
          ),
          vSpace2,
          Text(
            '$distance KM Away',
            style: Theme.of(context)
                .textTheme
                .labelLarge
                ?.copyWith(color: AppColors.white.withValues(alpha: 0.8)),
          ),
        ],
      );
    });
  }

  Row buildMoreTile() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          'Click to view more near by Masjids',
          style: TextStyle(color: AppColors.white),
        ),
        Iconify(
          AppIcons.arrowRight,
          size: 14,
          color: AppColors.white,
        )
      ],
    );
  }

  Positioned buildBackground() {
    return Positioned(
      top: -40,
      left: -220,
      right: 220,
      child: IgnorePointer(
        child: Transform.rotate(
          angle: pi / 40,
          child: Opacity(
            opacity: 0.3,
            child: Image.asset(
              AppAssets.artBoard,
              fit: BoxFit.cover,
            ),
          ),
        ),
      ),
    );
  }
}
