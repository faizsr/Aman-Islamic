import 'package:aman_mobile/src/core/common/custom_appbar.dart';
import 'package:aman_mobile/src/core/common/k_circular_loading.dart';
import 'package:aman_mobile/src/core/styles/app_colors.dart';
import 'package:aman_mobile/src/core/utils/constants/app_constants.dart';
import 'package:aman_mobile/src/features/calendar/presentation/controllers/calendar_controller.dart';
import 'package:aman_mobile/src/features/calendar/presentation/widgets/calendar_date_widget.dart';
import 'package:aman_mobile/src/features/calendar/presentation/widgets/calendar_prayer_times_widget.dart';
import 'package:aman_mobile/src/features/calendar/presentation/widgets/calendar_widget.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CalendarPage extends StatelessWidget {
  const CalendarPage({super.key});

  @override
  Widget build(BuildContext context) {
    final calendarCtlr = Get.find<CalendarController>();
    return Scaffold(
      appBar: buildAppbar(),
      body: Obx(() {
        if (calendarCtlr.isLoading.value) {
          return const KCircularLoading();
        }
        return ListView(
          padding: const EdgeInsets.all(12.0),
          children: [
            const CalendarWidget(),
            vSpace12,
            separator3,
            vSpace16,
            const CalendarPrayerTimes(),
            vSpace12,
            const CalendarDateWidget(),
            vSpace12,
          ],
        );
      }),
    );
  }

  PreferredSize buildAppbar() {
    final calendarCtlr = Get.find<CalendarController>();

    return PreferredSize(
      preferredSize: const Size.fromHeight(kToolbarHeight),
      child: Obx(() {
        final currentDay = calendarCtlr.monthData.value;
        final gregorian = currentDay.date?.gregorian;
        final hijri = currentDay.date?.hijri;
        String title = gregorian != null
            ? '${gregorian.month['en']}, ${gregorian.year}'
            : '';
        String subTitle =
            hijri != null ? "${hijri.month["en"]}, ${hijri.year}" : '';

        return CustomAppbar(
          title: title,
          subTitle: subTitle,
          bgColor: AppColors.white,
          borderLight: true,
        );
      }),
    );
  }
}
