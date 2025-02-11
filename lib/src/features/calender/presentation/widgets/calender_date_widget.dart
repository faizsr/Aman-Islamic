import 'package:aman_mobile/src/core/styles/app_colors.dart';
import 'package:aman_mobile/src/core/utils/constants/app_constants.dart';
import 'package:aman_mobile/src/features/calender/presentation/controllers/calender_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CalenderDateWidget extends StatelessWidget {
  const CalenderDateWidget({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final calendarCtlr = Get.find<CalenderController>();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        buildTitle(),
        vSpace16,
        Obx(() {
          final day = calendarCtlr.currentDay.value;
          final gDate =
              """${day.date?.gregorian.month['en']} ${day.date?.gregorian.day}, ${day.date?.gregorian.year}""";
          final hDate =
              """${day.date?.hijri.month['en']} ${day.date?.hijri.day}, ${day.date?.hijri.year}""";
          return Row(
            children: [
              buildDateTile(
                context: context,
                title: 'Gregorian Calender',
                date: gDate,
              ),
              hSpace16,
              buildDateTile(
                context: context,
                title: 'Islamic Calender',
                date: hDate,
              ),
            ],
          );
        }),
      ],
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
          color: AppColors.lightGreen.withValues(alpha: 0.2),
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

  Container buildTitle() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(12, 8, 12, 8),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8),
        color: AppColors.lightGreen,
      ),
      child: Text(
        'Date',
        style: TextStyle(color: AppColors.white),
      ),
    );
  }
}
