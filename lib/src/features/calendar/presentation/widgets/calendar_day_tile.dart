import 'package:aman_mobile/src/core/helper/date_helper.dart';
import 'package:aman_mobile/src/core/styles/app_colors.dart';
import 'package:aman_mobile/src/features/calendar/data/models/calendar_day_model.dart';
import 'package:aman_mobile/src/features/calendar/presentation/controllers/calendar_controller.dart';
import 'package:aman_mobile/src/features/calendar/presentation/controllers/fasting_controller.dart';
import 'package:aman_mobile/src/features/home/presentation/controllers/reward_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CalendarDayTile extends StatefulWidget {
  const CalendarDayTile({
    super.key,
    required this.isToday,
    required this.isSelected,
    required this.day,
    required this.isFasting,
    required this.isBgDark,
  });

  final bool isToday;
  final bool isSelected;
  final DailyPrayer day;
  final bool isFasting;
  final bool isBgDark;

  @override
  State<CalendarDayTile> createState() => _CalendarDayTileState();
}

class _CalendarDayTileState extends State<CalendarDayTile> {
  final calendarCtlr = Get.find<CalendarController>();
  final rewardCtlr = Get.find<RewardController>();
  late DateTime currentDate;

  FastingController? fastingCtlr;

  @override
  void initState() {
    currentDate = convertToDateTimeFromDayModel(widget.day);
    if (widget.isFasting) {
      fastingCtlr = Get.find<FastingController>();
      WidgetsBinding.instance.addPostFrameCallback((_) {
        fastingCtlr!.fetchInitialCheckInDays(currentDate);
      });
    }
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    bool holiday = widget.day.date!.hijri.holidays.isNotEmpty;
    return GestureDetector(
      onTap: () => calendarCtlr.selectDate(widget.day),
      child: Stack(
        children: [
          // date tile
          Container(
            alignment: Alignment.center,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: widget.isSelected && widget.isToday
                  ? AppColors.lightGreen.withValues(alpha: 0.2)
                  : widget.isSelected
                      ? AppColors.lightGreen.withValues(alpha: 0.2)
                      : null,
              border: widget.isToday ? Border.all(color: AppColors.teal) : null,
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  widget.day.date!.gregorian.day,
                  style: Theme.of(context).textTheme.labelLarge?.copyWith(
                      color: widget.isBgDark ? AppColors.white : null),
                ),
                Text(
                  widget.day.date!.hijri.day,
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: widget.isBgDark
                          ? AppColors.white.withValues(alpha: 0.8)
                          : Theme.of(context)
                              .textTheme
                              .labelLarge!
                              .color!
                              .withValues(alpha: 0.6)),
                ),
              ],
            ),
          ),
          // show circle marking for fasting days
          if (fastingCtlr != null)
            Positioned(
              top: 2,
              right: 4,
              child: Obx(() {
                bool isCheckIn = fastingCtlr!.checkInDays.contains(currentDate);
                return Visibility(
                  visible: isCheckIn,
                  child: Container(
                    height: 10,
                    width: 10,
                    decoration: BoxDecoration(
                      color: AppColors.green,
                      shape: BoxShape.circle,
                    ),
                  ),
                );
              }),
            ),
          // if contains any holiday show circle marking
          if (holiday)
            Positioned(
              top: 4,
              right: 4,
              child: Visibility(
                visible: holiday && !widget.isFasting,
                child: Container(
                  height: 8,
                  width: 8,
                  decoration: BoxDecoration(
                    color: AppColors.lightGreen,
                    shape: BoxShape.circle,
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}
