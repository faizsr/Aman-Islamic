import 'package:aman_mobile/src/core/router/app_router_constants.dart';
import 'package:aman_mobile/src/core/styles/app_colors.dart';
import 'package:aman_mobile/src/core/utils/constants/app_constants.dart';
import 'package:aman_mobile/src/core/utils/constants/app_icons.dart';
import 'package:aman_mobile/src/features/calendar/data/models/hijri_date_model.dart';
import 'package:aman_mobile/src/features/home/presentation/controllers/prayer_times_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconify_flutter/iconify_flutter.dart';

class CalendarDateSwitcher extends StatelessWidget {
  const CalendarDateSwitcher({super.key});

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
              final index = prayerTimesCtlr.currentDayIndex.value - 1;
              prayerTimesCtlr.changeDate(index);
            },
          ),
          hSpace4,
          if (hijri != null) buildDateText(hijri, context),
          const Spacer(),
          buildTodayBtn(prayerTimesCtlr, isToday, context),
          hSpace4,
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

  Widget buildDateText(Hijri hijri, BuildContext context) {
    return GestureDetector(
      onTap: () => Get.toNamed(AppRouterConstants.calendar),
      child: Text(
        '${hijri.day} ${hijri.month['en'] ?? ''} ${hijri.year} ${hijri.designation['abbreviated'] ?? ''}',
        style: Theme.of(context)
            .textTheme
            .labelLarge
            ?.copyWith(color: AppColors.white, fontFamily: lexendDeca),
      ),
    );
  }

  GestureDetector buildTodayBtn(PrayerTimesController prayerTimesCtlr,
      bool isToday, BuildContext context) {
    return GestureDetector(
      onTap: !isToday ? () => prayerTimesCtlr.getTodaysCalendar(true) : null,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 250),
        padding: const EdgeInsets.fromLTRB(8, 4, 8, 4),
        decoration: BoxDecoration(
          color: !isToday ? AppColors.darkGreen : AppColors.teal,
          borderRadius: BorderRadius.circular(6),
        ),
        child: Text(
          'Today',
          style: Theme.of(context).textTheme.bodySmall?.copyWith(
                color: !isToday
                    ? AppColors.white.withValues(alpha: 0.8)
                    : AppColors.black,
                fontFamily: lexendDeca,
              ),
        ),
      ),
    );
  }

  Widget buildArrowBtn({required String icon, void Function()? onTap}) {
    bool isRight = icon == AppIcons.arrowRightIos;
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: EdgeInsets.fromLTRB(isRight ? 4 : 0, 4, isRight ? 0 : 4, 4),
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
