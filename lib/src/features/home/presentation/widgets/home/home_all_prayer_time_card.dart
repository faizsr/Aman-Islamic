import 'dart:math';

import 'package:aman_mobile/src/core/styles/app_colors.dart';
import 'package:aman_mobile/src/core/utils/constants/app_assets.dart';
import 'package:aman_mobile/src/core/utils/constants/app_constants.dart';
import 'package:aman_mobile/src/core/utils/constants/app_icons.dart';
import 'package:aman_mobile/src/features/home/presentation/utils/prayer_dummy_data.dart';
import 'package:flutter/material.dart';
import 'package:iconify_flutter/iconify_flutter.dart';

class HomeAllPrayerTimeCard extends StatelessWidget {
  const HomeAllPrayerTimeCard({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    // final calenderController = Get.find<CalenderController>();
    // final todaysDate = DateTime.now();

    // final todaysPrayerTimes = calenderController.calenders.where(
    //   (calender) {
    //     for (int i = 1; i < 12; i++) {
    //       if (i == todaysDate.month) {
    //         return calender;
    //       }
    //     }
    //   },
    // );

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
            padding: const EdgeInsets.all(14),
            child: Column(
              children: [
                buildDaySwitcherTile(context),
                vSpace12,
                Container(
                  decoration: BoxDecoration(
                    color: AppColors.teal,
                    borderRadius: BorderRadius.circular(6),
                  ),
                  child: Stack(
                    children: [
                      ListView.separated(
                        padding: const EdgeInsets.all(8),
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        separatorBuilder: (context, index) => vSpace24,
                        itemCount: prayerDummyData.length,
                        itemBuilder: (context, index) {
                          var prayer = prayerDummyData[index];
                          return buildTimeTile(
                            context: context,
                            icon: prayer.icon,
                            name: prayer.name,
                            time: prayer.time,
                            isDone: prayer.isDone,
                            isSilent: prayer.isSilent,
                          );
                        },
                      ),
                    ],
                  ),
                )
              ],
            ),
          ),
        ],
      ),
    );
  }

  Row buildTimeTile({
    required BuildContext context,
    required String name,
    required String icon,
    bool isSilent = false,
    required String time,
    bool isDone = false,
  }) {
    return Row(
      children: [
        SizedBox(
          width: 18,
          height: 18,
          child: Iconify(icon),
        ),
        hSpace12,
        Text(
          name,
          style: Theme.of(context)
              .textTheme
              .bodyMedium
              ?.copyWith(color: AppColors.white),
        ),
        // hSpace12,
        // Iconify(
        //   isSilent ? AppIcons.volumeSlash : AppIcons.volumeHigh,
        //   size: 18,
        //   color: AppColors.darkGreen,
        // ),
        const Spacer(),
        Text(
          time,
          style: Theme.of(context).textTheme.labelLarge,
        ),
        hSpace12,
        Container(
          height: 18,
          width: 18,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: AppColors.darkGreen,
            borderRadius: BorderRadius.circular(6),
          ),
          child: isDone
              ? Iconify(AppIcons.check, size: 16)
              : const SizedBox.shrink(),
        ),
      ],
    );
  }

  Row buildDaySwitcherTile(BuildContext context) {
    return Row(
      children: [
        buildArrowBtn(AppIcons.arrowLeftIos),
        hSpace8,
        Text(
          '17 Jumada AI-Awwal 1445',
          style: Theme.of(context)
              .textTheme
              .labelLarge
              ?.copyWith(color: AppColors.white),
        ),
        const Spacer(),
        Container(
          padding: const EdgeInsets.fromLTRB(10, 4, 10, 4),
          decoration: BoxDecoration(
            color: AppColors.darkGreen,
            borderRadius: BorderRadius.circular(8),
          ),
          child: Text(
            'Today',
            style: Theme.of(context)
                .textTheme
                .bodyMedium
                ?.copyWith(color: AppColors.white.withValues(alpha: 0.8)),
          ),
        ),
        hSpace8,
        buildArrowBtn(AppIcons.arrowRightIos),
      ],
    );
  }

  Positioned buildBackground() {
    return Positioned(
      top: -30,
      left: -250,
      right: 250,
      child: IgnorePointer(
        child: Transform.scale(
          scale: 1.3,
          child: Transform.rotate(
            angle: pi / 40,
            child: Opacity(
              opacity: 0.5,
              child: Image.asset(
                AppAssets.artBoard,
                fit: BoxFit.cover,
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget buildArrowBtn(String icon) {
    return GestureDetector(
      onTap: () {
        debugPrint('Working');
      },
      child: Container(
        padding: const EdgeInsets.all(2),
        decoration: BoxDecoration(
          color: AppColors.darkGreen,
          borderRadius: BorderRadius.circular(8),
        ),
        child: Iconify(icon, color: AppColors.white, size: 22),
      ),
    );
  }
}
