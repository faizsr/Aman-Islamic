import 'package:aman_mobile/src/core/styles/app_colors.dart';
import 'package:aman_mobile/src/core/utils/constants/app_constants.dart';
import 'package:aman_mobile/src/core/utils/constants/app_icons.dart';
import 'package:aman_mobile/src/features/home/presentation/controllers/prayer_times_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconify_flutter/iconify_flutter.dart';

class CalenderDateSwitcher extends StatelessWidget {
  const CalenderDateSwitcher({super.key});

  @override
  Widget build(BuildContext context) {
    final prayerTimesCtlr = Get.find<PrayerTimesController>();

    return Obx(() {
      final hijri = prayerTimesCtlr.currentDay.value.date?.hijri;
      final isToday = prayerTimesCtlr.isToday.value;

      return Row(
        children: [
          buildArrowBtn(
            icon: AppIcons.arrowLeftIos,
            onTap: () {
              final index = prayerTimesCtlr.currentDayIndex.value;
              prayerTimesCtlr.changeDate(index - 1);
            },
          ),
          hSpace8,
          if (hijri != null)
            Text(
              '${hijri.day} ${hijri.month['en'] ?? ''} ${hijri.year} ${hijri.designation['abbreviated'] ?? ''}',
              style: Theme.of(context)
                  .textTheme
                  .labelLarge
                  ?.copyWith(color: AppColors.white, fontFamily: lexendDeca),
            ),
          const Spacer(),
          buildTodayBtn(prayerTimesCtlr, isToday, context),
          hSpace8,
          buildArrowBtn(
            icon: AppIcons.arrowRightIos,
            onTap: () {
              final index = prayerTimesCtlr.currentDayIndex.value;
              prayerTimesCtlr.changeDate(index + 1);
            },
          ),
        ],
      );
    });
  }

  GestureDetector buildTodayBtn(PrayerTimesController prayerTimesCtlr,
      bool isToday, BuildContext context) {
    return GestureDetector(
      onTap: () {
        prayerTimesCtlr.getTodaysCalenderIndex();
      },
      child: AnimatedOpacity(
        opacity: !isToday ? 1.0 : 0.0,
        duration: const Duration(milliseconds: 250),
        child: Container(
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
      ),
    );
  }

  Widget buildArrowBtn({required String icon, void Function()? onTap}) {
    return GestureDetector(
      onTap: onTap,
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
