import 'package:aman_mobile/src/core/styles/app_colors.dart';
import 'package:aman_mobile/src/core/utils/constants/app_constants.dart';
import 'package:aman_mobile/src/features/calendar/data/models/calendar_day_model.dart';
import 'package:aman_mobile/src/features/calendar/presentation/controllers/calendar_controller.dart';
import 'package:aman_mobile/src/features/calendar/presentation/widgets/calendar_day_tile.dart';
import 'package:aman_mobile/src/core/common/expandable_pageview.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

class CalendarWidget extends StatefulWidget {
  const CalendarWidget({
    super.key,
    this.isFasting = false,
    this.isBgDark = false,
  });

  final bool isFasting;
  final bool isBgDark;

  @override
  State<CalendarWidget> createState() => _CalendarWidgetState();
}

class _CalendarWidgetState extends State<CalendarWidget> {
  final now = DateTime.now();
  final calendarCtlr = Get.find<CalendarController>();

  @override
  void initState() {
    calendarCtlr.init();
    super.initState();
  }

  @override
  void dispose() {
    calendarCtlr.disposeValues();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        buildTopBar(),
        vSpace12,
        ExpandablePageView(
          initialPage: now.month - 1,
          onPageChanged: (value) {
            final calendar = calendarCtlr.calendar.value;
            final day = calendar.monthlyPrayers['${value + 1}']?[0];
            calendarCtlr.selectDate(day, false, true);
          },
          children: List.generate(
            calendarCtlr.calendar.value.monthlyPrayers.length,
            (index) {
              return Obx(() {
                final monthlyCalendar =
                    calendarCtlr.calendar.value.monthlyPrayers;
                final extendedCalendar = calendarCtlr.getExtentedCalendar(
                  monthlyCalendar['${index + 1}'] ?? [],
                );
                final selectedDate =
                    calendarCtlr.currentDay.value.date?.gregorian.date;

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
                    itemCount: extendedCalendar.length,
                    itemBuilder: (context, index) {
                      final day = extendedCalendar[index];
                      final now = DateTime.now();
                      final formattedNow = DateFormat('dd-MM-yyyy').format(now);
                      if (day != null) {
                        return buildDayTile(
                          day: day,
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
    required DailyPrayer day,
  }) {
    return CalendarDayTile(
      day: day,
      isToday: isToday,
      isSelected: isSelected,
      isFasting: widget.isFasting,
      isBgDark: widget.isBgDark,
    );
  }

  Container buildTopBar() {
    return Container(
      // margin: widget.isBgDark ? EdgeInsets.fromLTRB(8, 8, 8, 0) : null,
      padding: const EdgeInsets.fromLTRB(0, 12, 0, 12),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        color: widget.isBgDark ? AppColors.lightGreen : AppColors.green,
      ),
      child: Row(
        children: List.generate(
          7,
          (index) => Expanded(
            child: Text(
              ['Sun', 'Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat'][index],
              style: const TextStyle(color: Colors.white),
              textAlign: TextAlign.center,
            ),
          ),
        ),
      ),
    );
  }
}
