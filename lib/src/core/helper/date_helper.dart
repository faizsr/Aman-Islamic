import 'package:aman_mobile/src/core/di/dependency_injection.dart';
import 'package:aman_mobile/src/core/helper/timezone_helper.dart';
import 'package:aman_mobile/src/features/calendar/data/models/calendar_day_model.dart';
import 'package:intl/intl.dart';
import 'package:timezone/timezone.dart' as tz;
import 'package:timezone/data/latest_all.dart' as tz;

String convertToLocalTime(
  String time,
  String sourceTimezone, [
  String localTimezone = '',
]) {
  String timeStr = time.split(' ')[0];

  // Get local timezone
  String localTimezoneName = '';
  if (localTimezone.isNotEmpty) {
    localTimezoneName = localTimezone;
  } else {
    localTimezoneName = sl<TimezoneHelper>().getTimezone();
  }

  // Parse the time string (assuming "HH:mm" format)
  final timeParts = timeStr.split(':');
  final hour = int.parse(timeParts[0]);
  final minute = int.parse(timeParts[1]);

  // Use provided date or current date
  final date = DateTime.now();

  tz.initializeTimeZones();
  // Create DateTime in the source timezone
  final sourceLocation = tz.getLocation(sourceTimezone);
  final sourceTzDateTime = tz.TZDateTime(
    sourceLocation,
    date.year,
    date.month,
    date.day,
    hour,
    minute,
  );

  // Convert to local timezone
  final localLocation = tz.getLocation(localTimezoneName);
  final localDateTime = tz.TZDateTime.from(sourceTzDateTime, localLocation);
  // Format Converted Time
  final formattedTime = DateFormat('hh:mm a').format(localDateTime);
  return formattedTime;
}

DateTime convertToDateTime(String prayerTime, [DailyPrayer? calendar]) {
  final year = int.tryParse(calendar!.date!.gregorian.year);
  final month = calendar.date?.gregorian.month['number'] ?? 1;
  final day = int.tryParse(calendar.date!.gregorian.day);
  final now = DateTime.now();

  // Extract the time part and check if it's AM or PM
  final timeParts = prayerTime.split(' ');
  final time = timeParts[0];
  final isPM = timeParts.length > 1 && timeParts[1].toUpperCase() == 'PM';
  final isAM = timeParts.length > 1 && timeParts[1].toUpperCase() == 'AM';

  final list = time.split(':');
  var hour = int.parse(list[0]);
  final minute = int.parse(list[1]);

  // Convert to 24-hour format
  if (isPM && hour < 12) {
    hour += 12;
  } else if (isAM && hour == 12) {
    hour = 0;
  }

  return DateTime(
    year ?? now.year,
    month ?? now.month,
    day ?? now.day,
    hour,
    minute,
  );
}

int getNextPrayerIndex(List<String> prayerTimes) {
  final now = DateTime.now();
  final currentTime = DateTime(
    now.year,
    now.month,
    now.day,
    now.hour,
    now.minute,
  );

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
  return 0;
}

DateTime convertToDateTimeFromDayModel(DailyPrayer calendar) {
  final day = int.parse(calendar.date!.gregorian.day);
  final month = calendar.date!.gregorian.month['number'];
  final year = int.parse(calendar.date!.gregorian.year);

  final dateTime = DateTime.utc(year, month, day);

  return dateTime;
}
