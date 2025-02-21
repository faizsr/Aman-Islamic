import 'dart:developer';

import 'package:aman_mobile/src/core/helper/date_helper.dart';
import 'package:aman_mobile/src/core/styles/app_colors.dart';
import 'package:aman_mobile/src/core/utils/constants/app_constants.dart';
import 'package:aman_mobile/src/features/calender/presentation/controllers/calender_controller.dart';
import 'package:aman_mobile/src/features/home/presentation/utils/prayer_dummy_data.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconify_flutter/iconify_flutter.dart';

class CalenderPrayerTimes extends StatelessWidget {
  const CalenderPrayerTimes({super.key});

  @override
  Widget build(BuildContext context) {
    final calenderCtlr = Get.find<CalenderController>();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        buildTitle(context),
        vSpace8,
        MediaQuery.removePadding(
          context: context,
          removeTop: true,
          removeBottom: true,
          child: Obx(() {
            final timings = calenderCtlr.currentDay.value.timings;
            final prayerTimes = [
              timings?.fajr,
              timings?.sunrise,
              timings?.dhuhr,
              timings?.asr,
              timings?.maghrib,
              timings?.isha
            ];
            log('Prayer times: $prayerTimes');

            final nextPrayerIndex =
                getNextPrayerIndex(prayerTimes.map((t) => t ?? '').toList());

            return ListView.separated(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              separatorBuilder: (context, index) => vSpace2,
              itemCount: 6,
              itemBuilder: (context, index) {
                var prayer = prayerDummyData[index];

                return buildTimeTile(
                  context: context,
                  icon: prayer.icon,
                  name: calenderCtlr.prayerNames[index],
                  time: prayerTimes[index] ?? '',
                  isDone: prayer.isDone,
                  isSilent: prayer.isSilent,
                  isNextPrayer: index == nextPrayerIndex,
                );
              },
            );
          }),
        ),
      ],
    );
  }

  Widget buildTitle(BuildContext context) {
    return Container(
      alignment: Alignment.center,
      padding: EdgeInsets.fromLTRB(12, 12, 12, 12),
      width: double.infinity,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        color: AppColors.green,
      ),
      child: Text(
        'Prayer Times',
        style: Theme.of(context)
            .textTheme
            .labelLarge
            ?.copyWith(color: AppColors.white),
      ),
    );
  }

  Widget buildTimeTile({
    required BuildContext context,
    required String name,
    required String icon,
    bool isSilent = false,
    required String time,
    bool isDone = false,
    required bool isNextPrayer,
  }) {
    log('Time: $time');
    final convertedTime = convert24To12Format(time);

    return Container(
      padding: const EdgeInsets.fromLTRB(10, 14, 10, 14),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8),
        color:
            isNextPrayer ? AppColors.lightGreen.withValues(alpha: 0.1) : null,
      ),
      child: Row(
        children: [
          SizedBox(width: 18, height: 18, child: Iconify(icon)),
          hSpace16,
          Text(
            name,
            style: Theme.of(context)
                .textTheme
                .labelLarge
                ?.copyWith(fontFamily: lexendDeca),
          ),
          const Spacer(),
          Text(
            convertedTime,
            style: Theme.of(context)
                .textTheme
                .bodyMedium
                ?.copyWith(fontFamily: lexendDeca),
          ),
        ],
      ),
    );
  }
}
