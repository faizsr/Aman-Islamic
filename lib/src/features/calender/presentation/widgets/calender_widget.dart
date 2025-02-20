import 'dart:developer';

import 'package:aman_mobile/src/core/styles/app_colors.dart';
import 'package:aman_mobile/src/core/utils/constants/app_constants.dart';
import 'package:aman_mobile/src/features/calender/data/models/calender_day_model.dart';
import 'package:aman_mobile/src/features/calender/presentation/controllers/calender_controller.dart';
import 'package:aman_mobile/src/features/calender/presentation/widgets/calender_day_tile.dart';
import 'package:aman_mobile/src/core/common/expandable_pageview.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

class CalenderWidget extends StatefulWidget {
  const CalenderWidget({
    super.key,
    this.isFasting = false,
  });

  final bool isFasting;

  @override
  State<CalenderWidget> createState() => _CalenderWidgetState();
}

class _CalenderWidgetState extends State<CalenderWidget> {
  final now = DateTime.now();
  final calenderCtlr = Get.find<CalenderController>();

  @override
  void initState() {
    calenderCtlr.init();
    super.initState();
  }

  @override
  void dispose() {
    calenderCtlr.disposeValues();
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
            log('Initial: $value');
            final calender = calenderCtlr.calender.value;
            final day = calender.monthlyPrayers['${value + 1}']?[0];
            calenderCtlr.selectDate(day, false, true);
          },
          children: List.generate(12, (index) {
            return Obx(() {
              final monthlyCalender =
                  calenderCtlr.calender.value.monthlyPrayers;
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
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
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
          }),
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
    return CalenderDayTile(
      day: day,
      isToday: isToday,
      isSelected: isSelected,
      isFasting: widget.isFasting,
    );
  }

  Container buildTopBar() {
    return Container(
      padding: const EdgeInsets.fromLTRB(0, 12, 0, 12),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        color: AppColors.green,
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
