import 'package:aman_mobile/src/core/common/k_icon_button.dart';
import 'package:aman_mobile/src/core/router/app_router_constants.dart';
import 'package:aman_mobile/src/core/styles/app_colors.dart';
import 'package:aman_mobile/src/core/styles/app_textstyles.dart';
import 'package:aman_mobile/src/core/utils/constants/app_assets.dart';
import 'package:aman_mobile/src/core/utils/constants/app_constants.dart';
import 'package:aman_mobile/src/core/utils/constants/app_icons.dart';
import 'package:aman_mobile/src/features/home/presentation/controllers/home_controller.dart';
import 'package:aman_mobile/src/features/home/presentation/controllers/prayer_times_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconify_flutter/iconify_flutter.dart';

class HomeNextPrayerCard extends StatefulWidget {
  const HomeNextPrayerCard({
    super.key,
  });

  @override
  State<HomeNextPrayerCard> createState() => _HomeNextPrayerCardState();
}

class _HomeNextPrayerCardState extends State<HomeNextPrayerCard> {
  final prayerTimesCtlr = Get.find<PrayerTimesController>();
  final homeCtlr = Get.find<HomeController>();

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      return Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [AppColors.lightGreen, AppColors.green],
          ),
          borderRadius: BorderRadius.circular(10),
        ),
        child: Stack(
          children: [
            buildBackground(),
            Padding(
              padding: const EdgeInsets.all(12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      buildLocationTile(context),
                      const Spacer(),
                    ],
                  ),
                  vSpace20,
                  buildNextPrayerTile(context),
                  vSpace24,
                  buildNextPrayerInTimer(context),
                ],
              ),
            ),
            buildPermissionWarning(context),
          ],
        ),
      );
    });
  }

  Positioned buildPermissionWarning(BuildContext context) {
    return Positioned(
      top: 4,
      right: 4,
      child: Obx(() {
        final noti = homeCtlr.notificationEnabled.value;
        final loc = homeCtlr.locationEnabled.value;
        final isLabelVisible = !noti && !loc
            ? true
            : !noti || !loc
                ? true
                : false;
        return Badge(
          offset: Offset(-8, 0),
          alignment: Alignment.centerRight,
          label: Iconify(AppIcons.warning, size: 18),
          isLabelVisible: isLabelVisible,
          child: KIconButton(
            icon: AppIcons.settings,
            iconSize: 22,
            color: AppColors.white,
            onPressed: () => Get.toNamed(AppRouterConstants.settings),
          ),
        );
      }),
    );
  }

  Expanded buildAllowNotiWarning(BuildContext context) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.fromLTRB(4, 4, 8, 4),
        decoration: BoxDecoration(
          color: Color(0xFFFF8800),
          borderRadius: BorderRadius.circular(20),
        ),
        child: Row(
          children: [
            Iconify(
              AppIcons.error2,
              size: 18,
              color: AppColors.white,
            ),
            hSpace4,
            Expanded(
              child: Text(
                'Allow Adhan Notification',
                style: Theme.of(context)
                    .textTheme
                    .bodySmall
                    ?.copyWith(color: AppColors.white),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Row buildNextPrayerInTimer(BuildContext context) {
    final timer = prayerTimesCtlr.timeUntilNextPrayer.value;
    return Row(
      children: [
        Text(
          'Next prayer in $timer',
          style: Theme.of(context)
              .textTheme
              .labelLarge
              ?.copyWith(height: 1, color: AppColors.white),
        ),
        hSpace12,
        Expanded(child: separator),
      ],
    );
  }

  Column buildNextPrayerTile(BuildContext context) {
    final prayerTime = prayerTimesCtlr.nextPrayerTime.value;
    return Column(
      children: [
        Text(
          prayerTimesCtlr.nextPrayerName.value,
          style: AppTextstyles.subTitleLg.copyWith(color: AppColors.white),
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              prayerTime.isNotEmpty ? prayerTime.split(' ')[0] : '',
              style: Theme.of(context).textTheme.headlineLarge?.copyWith(
                  color: AppColors.white, fontWeight: FontWeight.bold),
            ),
            Text(
              prayerTime.isNotEmpty ? ' ${prayerTime.split(' ')[1]}' : '',
              style: Theme.of(context).textTheme.headlineLarge?.copyWith(
                  color: AppColors.lightGreen, fontWeight: FontWeight.bold),
            ),
          ],
        ),
      ],
    );
  }

  Widget buildLocationTile(BuildContext context) {
    String locationText = '';
    final location = homeCtlr.location.value;
    if (location != null &&
        location.place.isNotEmpty &&
        location.district.isNotEmpty) {
      locationText = '${location.place}, ${location.district}';
    } else if (location != null && location.place.isNotEmpty) {
      locationText = location.place;
    } else if (location != null && location.district.isNotEmpty) {
      locationText = location.district;
    } else if (location != null && location.region.isNotEmpty) {
      locationText = location.region;
    } else if (location != null && location.country.isNotEmpty) {
      locationText = location.country;
    }
    return GestureDetector(
      onTap: () {
        Get.toNamed(AppRouterConstants.changeLocation);
      },
      child: Container(
        padding: const EdgeInsets.all(2),
        decoration: BoxDecoration(
          color: AppColors.green.withValues(alpha: 0.8),
          borderRadius: BorderRadius.circular(20),
        ),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(4),
              decoration: BoxDecoration(
                color: AppColors.lightGreen,
                shape: BoxShape.circle,
              ),
              child: Iconify(
                AppIcons.location,
                size: 14,
              ),
            ),
            if (locationText.isNotEmpty) ...[
              hSpace8,
              Text(
                locationText,
                style: Theme.of(context)
                    .textTheme
                    .bodySmall
                    ?.copyWith(color: AppColors.white),
              ),
              hSpace8,
            ]
          ],
        ),
      ),
    );
  }

  Positioned buildBackground() {
    return Positioned.fill(
      child: ClipRRect(
        borderRadius: BorderRadius.circular(10),
        child: Opacity(
          opacity: 0.2,
          child: Image.asset(
            AppAssets.mosque,
            fit: BoxFit.cover,
          ),
        ),
      ),
    );
  }
}
