String convert24To12Format(String timeStr) {
  // Extract the time part before (IST)
  String time = timeStr.split(' ')[0];

  // Split hours and minutes
  List<String> parts = time.split(':');
  int hours = int.parse(parts[0]);
  int minutes = int.parse(parts[1]);

  // Determine
  String period = hours >= 12 ? 'PM' : 'AM';

  // Convert hours to 12-hour format
  if (hours > 12) {
    hours -= 12;
  } else if (hours == 0) {
    hours = 12;
  }

  // Format the time with padded zeros
  return '${hours.toString().padLeft(2, '0')}:${minutes.toString().padLeft(2, '0')} $period';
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
