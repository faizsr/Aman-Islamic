import 'package:aman_mobile/src/core/di/dependency_injection.dart';
import 'package:aman_mobile/src/core/helper/date_helper.dart';
import 'package:aman_mobile/src/core/helper/timezone_helper.dart';
import 'package:aman_mobile/src/core/services/api_service.dart';
import 'package:aman_mobile/src/core/services/notification_services.dart';
import 'package:aman_mobile/src/features/calendar/data/models/calendar_day_model.dart';
import 'package:flutter/foundation.dart';

Future<void> schedulePrayerNotifications() async {
  final notiService = NotiServices();
  final calendar = await ApiService.fetchTimingsForTwoWeeks();
  await notiService.cancelAllNoti();
  int id = 1;
  final localTimezone = sl<TimezoneHelper>().getTimezone();

  final schedules = await compute(_computeNotificationData, {
    'calendar': calendar,
    'timezone': localTimezone,
  }, debugLabel: 'Schedule Noti Thread');

  for (var schedule in schedules) {
    notiService.scheduleNoti(
      id: id++,
      title: schedule.title,
      body: schedule.body,
      time: schedule.dateTime,
      fajr: schedule.fajr,
    );
  }

  await notiService.getPendingNoti();
}

List<_ScheduleNotiData> _computeNotificationData(
  Map<String, dynamic> inputData,
) {
  final calendar = inputData['calendar'] as List<DailyPrayer>;
  final localTimezone = inputData['timezone'] as String;
  List<_ScheduleNotiData> schedules = [];

  // Process each day's data and prepare schedule details
  for (var dailyPrayer in calendar) {
    final timings = dailyPrayer.timings?.toJson() ?? {};
    final timezone = dailyPrayer.meta!.timezone;
    timings.remove('Sunrise');

    for (var key in timings.keys) {
      final now = DateTime.now();
      final time = timings[key];
      // Assume convertToLocalTime and convertToDateTime are pure functions
      final localTime = convertToLocalTime(time, timezone, localTimezone);
      final dateTime = convertToDateTime(localTime, dailyPrayer);
      if (dateTime.isAfter(now)) {
        schedules.add(
          _ScheduleNotiData(
            id: schedules.length + 1,
            title: 'Pray $key now! $localTime',
            body: 'Perform Salah and record to earn rewards',
            dateTime: dateTime,
            fajr: key.toLowerCase() == 'fajr',
          ),
        );
      }
    }
  }
  return schedules;
}

class _ScheduleNotiData {
  final int id;
  final String title;
  final String body;
  final DateTime dateTime;
  final bool fajr;

  _ScheduleNotiData({
    required this.id,
    required this.title,
    required this.body,
    required this.dateTime,
    required this.fajr,
  });
}
