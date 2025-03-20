import 'dart:developer';

import 'package:aman_mobile/src/core/helper/date_helper.dart';
import 'package:aman_mobile/src/core/styles/app_colors.dart';
import 'package:aman_mobile/src/core/utils/constants/app_constants.dart';
import 'package:aman_mobile/src/features/calendar/presentation/controllers/calendar_controller.dart';
import 'package:aman_mobile/src/features/home/data/models/home_models.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconify_flutter/iconify_flutter.dart';

class CalendarPrayerTimes extends StatelessWidget {
  const CalendarPrayerTimes({super.key});

  @override
  Widget build(BuildContext context) {
    final calendarCtlr = Get.find<CalendarController>();

    return SingleChildScrollView(
      child: Padding(
        padding: EdgeInsets.fromLTRB(12, 4, 12, 4),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            MediaQuery.removePadding(
              context: context,
              removeTop: true,
              removeBottom: true,
              child: Obx(() {
                final timings = calendarCtlr.currentDay.value.timings;
                final prayerTimes = [
                  timings?.fajr,
                  timings?.sunrise,
                  timings?.dhuhr,
                  timings?.asr,
                  timings?.maghrib,
                  timings?.isha
                ];

                final nextPrayerIndex = getNextPrayerIndex(
                    prayerTimes.map((t) => t ?? '').toList());
                final timezone = calendarCtlr.currentDay.value.meta?.timezone;
                log('Timezone: $timezone');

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
                      name: calendarCtlr.prayerNames[index],
                      time: prayerTimes[index] ?? '',
                      isNextPrayer: index == nextPrayerIndex,
                      timezone: timezone ?? '',
                    );
                  },
                );
              }),
            ),
          ],
        ),
      ),
    );
  }

  Widget buildTitle(BuildContext context) {
    return Text(
      'Prayer Times',
      style: Theme.of(context)
          .textTheme
          .titleMedium
          ?.copyWith(color: AppColors.black, fontFamily: sfPro),
    );
  }

  Widget buildTimeTile({
    required BuildContext context,
    required String name,
    required String icon,
    required String time,
    required bool isNextPrayer,
    required String timezone,
  }) {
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
            convertToLocalTime(time, timezone),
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
