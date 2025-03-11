import 'dart:developer';

import 'package:aman_mobile/src/features/calendar/data/models/calendar_day_model.dart';
import 'package:aman_mobile/src/features/home/presentation/controllers/home_controller.dart';
import 'package:flutter_timezone/flutter_timezone.dart';
import 'package:timezone/data/latest_all.dart' as tz;
import 'package:timezone/timezone.dart' as tz;
import 'package:get/get.dart';
import 'package:intl/intl.dart';

String convert24To12Format(String timeStr) {
  final homeCtlr = Get.find<HomeController>();
  // Extract the time part before (IST)
  String time = timeStr.split(' ')[0];

  // Split hours and minutes
  List<String> parts = time.split(':');
  int hours = int.parse(parts[0]);
  int minutes = int.parse(parts[1]);
  final now = DateTime.now();
  final utcTime =
      DateTime(now.year, now.month, now.day, hours, minutes).toUtc();

  // log('UTC Time: $utcTime');

  // String timezone = await FlutterTimezone.getLocalTimezone();
  // log('Timezone: $timezone');
  String timezone = homeCtlr.currentTimezone.value.isNotEmpty
      ? homeCtlr.currentTimezone.value
      : 'Asia/Kolkata';

  DateTime istTime = tz.TZDateTime.from(utcTime, tz.getLocation(timezone));

  int newHour = istTime.hour;
  int newMinute = istTime.minute;

  // Determine
  String period = newHour >= 12 ? 'PM' : 'AM';

  // Convert hours to 12-hour format
  if (newHour > 12) {
    newHour -= 12;
  } else if (newHour == 0) {
    newHour = 12;
  }

  // Format the time with padded zeros
  return '${newHour.toString().padLeft(2, '0')}:${newMinute.toString().padLeft(2, '0')} $period';
}

Future<String> convert24To12Format2(String timeStr) async {
  // Extract the time part before (IST)
  String time = timeStr.split(' ')[0];

  // Split hours and minutes
  List<String> parts = time.split(':');
  int hours = int.parse(parts[0]);
  int minutes = int.parse(parts[1]);
  final now = DateTime.now();
  final utcTime =
      DateTime(now.year, now.month, now.day, hours, minutes).toUtc();

  tz.initializeTimeZones();
  final timezone = await FlutterTimezone.getLocalTimezone();
  tz.setLocalLocation(tz.getLocation(timezone));

  DateTime istTime = tz.TZDateTime.from(utcTime, tz.local);

  int newHour = istTime.hour;
  int newMinute = istTime.minute;

  // Determine
  String period = newHour >= 12 ? 'PM' : 'AM';

  // Convert hours to 12-hour format
  if (newHour > 12) {
    newHour -= 12;
  } else if (newHour == 0) {
    newHour = 12;
  }

  // Format the time with padded zeros
  return '${newHour.toString().padLeft(2, '0')}:${newMinute.toString().padLeft(2, '0')} $period';
}

DateTime convert12To24DateTime(String timeStr, [DateTime? date]) {
  // Use current date if no date is provided
  final now = date ?? DateTime.now();

  // Check if the time string is valid
  if (timeStr.isEmpty) {
    return now; // Return current time if input is empty
  }

  // Extract time and period (AM/PM)
  List<String> parts = timeStr.split(' ');
  String time = parts[0];
  String period = parts[1].toUpperCase(); // Ensure AM/PM is uppercase

  // Split hours and minutes
  List<String> timeParts = time.split(':');
  int hours = int.parse(timeParts[0]);
  int minutes = int.parse(timeParts[1]);

  // Convert to 24-hour format
  if (period == 'PM' && hours < 12) {
    hours += 12;
  } else if (period == 'AM' && hours == 12) {
    hours = 0;
  }

  // Create DateTime object with the provided or current date and converted time
  return DateTime(now.year, now.month, now.day, hours, minutes);
}

int getNextPrayerIndex(List<String> prayerTimes) {
  final now = DateTime.now();
  final currentTime =
      DateTime(now.year, now.month, now.day, now.hour, now.minute);

  for (int i = 0; i < prayerTimes.length; i++) {
    if (prayerTimes[i].isEmpty) continue;

    final timeStr = prayerTimes[i].split(' ')[0];
    final parts = timeStr.split(':');
    final hours = int.parse(parts[0]);
    final minutes = int.parse(parts[1]);

    final prayerTime = DateTime(now.year, now.month, now.day, hours, minutes);

    if (prayerTime.isAfter(currentTime)) {
      return i;
    }
  }
  // If all prayers have passed for today, return -1
  return -1;
}

DateTime convertToDateTime(String prayerTime,
    [int? year, int? month, int? day]) {
  final now = DateTime.now();

  // Extract the time part before the timezone indicator
  final time = prayerTime.split(' ')[0];
  final list = time.split(':');
  final hour = int.parse(list[0]);
  final minute = int.parse(list[1]);

  // Create a UTC DateTime
  final utcDateTime = DateTime.utc(
      year ?? now.year, month ?? now.month, day ?? now.day, hour, minute);

  // Convert to local time
  tz.initializeTimeZones();
  try {
    final localTimezone = tz.local;
    final localDateTime = tz.TZDateTime.from(utcDateTime, localTimezone);
    return localDateTime;
  } catch (e) {
    log('Error converting to local time: $e');
    // Fallback to device's local time interpretation if timezone conversion fails
    return DateTime(
        year ?? now.year, month ?? now.month, day ?? now.day, hour, minute);
  }
}

DateTime convertToDateTimeFromDayModel(DailyPrayer calendar) {
  final day = int.parse(calendar.date!.gregorian.day);
  final month = calendar.date!.gregorian.month['number'];
  final year = int.parse(calendar.date!.gregorian.year);

  final dateTime = DateTime.utc(year, month, day);

  return dateTime;
}

extension DateHelper on DateTime {
  String formatDate() {
    final formatter = DateFormat('dd-MMM-yyyy');
    return formatter.format(this);
  }

  bool isSameDate(DateTime other) {
    return year == other.year && month == other.month && day == other.day;
  }

  int getDifferenceInDaysWithNow() {
    final now = DateTime.now();
    return now.difference(this).inDays;
  }
}
