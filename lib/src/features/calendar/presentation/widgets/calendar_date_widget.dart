import 'package:aman_mobile/src/core/helper/responsive_helper.dart';
import 'package:aman_mobile/src/core/styles/app_colors.dart';
import 'package:aman_mobile/src/core/utils/constants/app_constants.dart';
import 'package:aman_mobile/src/features/calendar/data/models/hijri_date_model.dart';
import 'package:aman_mobile/src/features/calendar/presentation/controllers/calendar_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CalendarDateWidget extends StatelessWidget {
  const CalendarDateWidget({
    super.key,
    this.disableTitle = false,
  });

  final bool disableTitle;

  @override
  Widget build(BuildContext context) {
    final calendarCtlr = Get.find<CalendarController>();
    double w = ResponsiveHelper.getWidth(context);

    return Obx(() {
      final day = calendarCtlr.currentDay.value;
      final gregorian = day.date?.gregorian;
      final hijri = day.date?.hijri;
      final hDate = "${hijri?.month['en']} ${hijri?.day}, ${hijri?.year}";
      final gDate =
          "${gregorian?.month['en']} ${gregorian?.day}, ${gregorian?.year}";

      return Padding(
        padding: EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                buildDateTile(
                  context: context,
                  title: 'Gregorian Calendar',
                  date: gDate,
                ),
                hSpace12,
                buildDateTile(
                  context: context,
                  title: 'Islamic Calendar',
                  date: hDate,
                ),
              ],
            ),
            vSpace16,
            if (hijri!.holidays.isNotEmpty) buildHolidayTile(w, context, hijri),
          ],
        ),
      );
    });
  }

  Container buildHolidayTile(double w, BuildContext context, Hijri hijri) {
    return Container(
      width: w,
      padding: const EdgeInsets.fromLTRB(12, 10, 12, 10),
      decoration: BoxDecoration(
        color: AppColors.lightGreen.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Holidays',
            style: Theme.of(context)
                .textTheme
                .bodyMedium
                ?.copyWith(fontFamily: lexendDeca, color: AppColors.lightGreen),
          ),
          vSpace4,
          Text(
            hijri.holidays.isNotEmpty ? hijri.holidays[0] : '',
            style: Theme.of(context)
                .textTheme
                .bodyMedium
                ?.copyWith(fontFamily: lexendDeca),
          ),
        ],
      ),
    );
  }

  Expanded buildDateTile({
    required BuildContext context,
    required String title,
    required String date,
  }) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.fromLTRB(12, 10, 12, 10),
        decoration: BoxDecoration(
          color: AppColors.lightGreen.withValues(alpha: 0.1),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  fontFamily: lexendDeca, color: AppColors.lightGreen),
            ),
            vSpace4,
            Text(
              date,
              style: Theme.of(context)
                  .textTheme
                  .bodyMedium
                  ?.copyWith(fontFamily: lexendDeca),
            ),
          ],
        ),
      ),
    );
  }

  Widget buildTitle(BuildContext context) {
    return Opacity(
      opacity: 0.6,
      child: Text(
        'Date',
        style: Theme.of(context).textTheme.labelLarge,
      ),
    );
  }
}
