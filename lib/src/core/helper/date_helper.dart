import 'package:aman_mobile/src/features/home/presentation/controllers/home_controller.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:timezone/timezone.dart' as tz;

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
  final time = prayerTime.toString().split(' ')[0];
  final list = time.split(':');
  final hour = int.parse(list[0]);
  final minute = int.parse(list[1]);
  final dateTime = DateTime(
      year ?? now.year, month ?? now.month, day ?? now.day, hour, minute);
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
