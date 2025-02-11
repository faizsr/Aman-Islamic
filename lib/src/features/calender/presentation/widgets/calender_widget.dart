import 'package:aman_mobile/src/core/helper/responsive_helper.dart';
import 'package:aman_mobile/src/core/styles/app_colors.dart';
import 'package:aman_mobile/src/core/utils/constants/app_constants.dart';
import 'package:aman_mobile/src/features/calender/data/models/calender_day_model.dart';
import 'package:aman_mobile/src/features/calender/presentation/controllers/calender_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

class CalenderWidget extends StatefulWidget {
  const CalenderWidget({
    super.key,
  });

  @override
  State<CalenderWidget> createState() => _CalenderWidgetState();
}

class _CalenderWidgetState extends State<CalenderWidget> {
  final calenderCtlr = Get.find<CalenderController>();
  late PageController pageController;

  @override
  void initState() {
    calenderCtlr.init();
    final now = DateTime.now();
    pageController = PageController(initialPage: now.month - 1);
    super.initState();
  }

  @override
  void dispose() {
    calenderCtlr.disposeValues();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    double h = ResponsiveHelper.getHeight(context);

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          padding: const EdgeInsets.fromLTRB(0, 12, 0, 12),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12),
            color: AppColors.green,
          ),
          child: Row(
            children: [
              buildTitleText('Sun'),
              buildTitleText('Mon'),
              buildTitleText('Tue'),
              buildTitleText('Wed'),
              buildTitleText('Thu'),
              buildTitleText('Fri'),
              buildTitleText('Sat'),
            ],
          ),
        ),
        vSpace8,
        SizedBox(
          height: h * 0.31,
          child: PageView.builder(
            itemCount: 12,
            controller: pageController,
            onPageChanged: (value) {
              final calender = calenderCtlr.calender.value;
              final day = calender.monthlyPrayers['${value + 1}']?[0];
              calenderCtlr.selectDate(day, false, true);
            },
            itemBuilder: (context, index) {
              return Obx(() {
                final monthlyCalender =
                    calenderCtlr.calender.value.monthlyPrayers;

                // Ensure the list has at least 35 elements
                final extendedCalender = calenderCtlr
                    .getExtentedCalender(monthlyCalender['${index + 1}'] ?? []);
                final selectedDate =
                    calenderCtlr.currentDay.value.date?.gregorian.date;

                return MediaQuery.removePadding(
                  context: context,
                  removeTop: true,
                  removeBottom: true,
                  child: GridView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 7,
                      childAspectRatio: 1 / 1,
                      mainAxisSpacing: 4,
                      crossAxisSpacing: 4,
                    ),
                    itemCount: extendedCalender.length,
                    itemBuilder: (context, index) {
                      final day = extendedCalender[index];
                      final now = DateTime.now();
                      final formattedNow = DateFormat('dd-MM-yyyy').format(now);
                      if (day != null) {
                        return buildDayTile(
                          day: day,
                          context: context,
                          isToday: formattedNow == day.date?.gregorian.date,
                          isSelected: selectedDate == day.date?.gregorian.date,
                        );
                      }
                      return const SizedBox.shrink();
                    },
                  ),
                );
              });
            },
          ),
        ),
      ],
    );
  }

  Widget buildDayTile({
    required bool isToday,
    required bool isSelected,
    required BuildContext context,
    required DailyPrayer day,
  }) {
    return GestureDetector(
      onTap: () {
        calenderCtlr.selectDate(day);
      },
      child: Container(
        alignment: Alignment.center,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: isSelected && isToday
              ? AppColors.lightGreen.withValues(alpha: 0.2)
              : isSelected
                  ? AppColors.lightGreen.withValues(alpha: 0.2)
                  : null,
          border: isToday ? Border.all(color: AppColors.teal) : null,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              day.date!.gregorian.day,
              style: Theme.of(context).textTheme.labelLarge,
            ),
            Text(
              day.date!.hijri.day,
              style: Theme.of(context)
                  .textTheme
                  .bodySmall
                  ?.copyWith(color: AppColors.black.withValues(alpha: 0.4)),
            ),
          ],
        ),
      ),
    );
  }

  Expanded buildTitleText(String text) {
    return Expanded(
      child: Text(
        text,
        style: TextStyle(color: AppColors.white),
        textAlign: TextAlign.center,
      ),
    );
  }
}
