import 'package:aman_mobile/src/core/common/custom_appbar.dart';
import 'package:aman_mobile/src/core/common/k_circular_loading.dart';
import 'package:aman_mobile/src/core/common/k_text_button.dart';
import 'package:aman_mobile/src/core/helper/date_helper.dart';
import 'package:aman_mobile/src/core/helper/responsive_helper.dart';
import 'package:aman_mobile/src/core/router/app_router_constants.dart';
import 'package:aman_mobile/src/core/styles/app_colors.dart';
import 'package:aman_mobile/src/core/utils/constants/app_constants.dart';
import 'package:aman_mobile/src/features/auth/presentation/controllers/auth_controller.dart';
import 'package:aman_mobile/src/features/calendar/data/models/calendar_day_model.dart';
import 'package:aman_mobile/src/features/calendar/presentation/controllers/calendar_controller.dart';
import 'package:aman_mobile/src/features/calendar/presentation/widgets/calendar_date_widget.dart';
import 'package:aman_mobile/src/features/calendar/presentation/widgets/calendar_widget.dart';
import 'package:aman_mobile/src/features/calendar/presentation/controllers/fasting_controller.dart';
import 'package:aman_mobile/src/features/calendar/presentation/widgets/fasting_time_tile.dart';
import 'package:aman_mobile/src/features/calendar/data/models/timings_model.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class FastingPage extends StatelessWidget {
  const FastingPage({super.key});

  void checkIn(DailyPrayer day) {
    final fastingCtlr = Get.find<FastingController>();
    final authCtlr = Get.find<AuthController>();
    if (authCtlr.loggedInStatus.value) {
      fastingCtlr.checkIn(day);
    } else {
      Get.toNamed(AppRouterConstants.signInEmail);
    }
  }

  @override
  Widget build(BuildContext context) {
    double w = ResponsiveHelper.getWidth(context);
    final calendarCtlr = Get.find<CalendarController>();
    final now = DateTime.now();

    return Scaffold(
      appBar: buildAppbar(context),
      body: Obx(() {
        if (calendarCtlr.isLoading.value) {
          return const KCircularLoading();
        }
        final day = calendarCtlr.currentDay.value;
        final timings = calendarCtlr.currentDay.value.timings;
        final dateTime = convertToDateTimeFromDayModel(day);
        bool isAfter = dateTime.isAfter(now);

        return Padding(
          padding: const EdgeInsets.all(12.0),
          child: Column(
            children: [
              const CalendarWidget(isFasting: true),
              vSpace12,
              buildFastingTimes(timings),
              vSpace12,
              Spacer(),
              const CalendarDateWidget(disableTitle: true),
              if (!isAfter) ...[
                vSpace16,
                buildCheckInBtn(w, day),
              ],
              vSpace8,
              buildTotalDaysText(context),
              vSpace8,
            ],
          ),
        );
      }),
    );
  }

  SizedBox buildCheckInBtn(double w, DailyPrayer day) {
    final fastingCtlr = Get.find<FastingController>();
    final dateTime = convertToDateTimeFromDayModel(day);
    bool isChecked = fastingCtlr.checkInDays.contains(dateTime);
    return SizedBox(
      width: w,
      height: 48,
      child: KTextButton(
        labelLarge: true,
        borderRadius: 12,
        label: isChecked ? 'Checked-in' : 'Fasting Check-in',
        bgColor: isChecked ? AppColors.teal : AppColors.green,
        onPressed: isChecked ? null : () => checkIn(day),
      ),
    );
  }

  Row buildFastingTimes(Timings? timings) {
    return Row(
      children: [
        FastingTimeTile(
          title: 'Fasting Time',
          time: timings?.fajr ?? '',
        ),
        hSpace12,
        FastingTimeTile(
          title: 'Iftar Time',
          time: timings?.maghrib ?? '',
        ),
      ],
    );
  }

  Text buildTotalDaysText(BuildContext context) {
    final fastingCtlr = Get.find<FastingController>();

    return Text(
      'Total Check-in: ${fastingCtlr.checkInDays.length}',
      style: Theme.of(context)
          .textTheme
          .bodyMedium
          ?.copyWith(color: AppColors.green),
    );
  }

  PreferredSize buildAppbar(BuildContext context) {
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
          borderLight: true,
          bgColor: Theme.of(context).primaryColor,
        );
      }),
    );
  }
}
