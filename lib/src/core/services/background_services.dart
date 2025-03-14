import 'package:aman_mobile/src/core/services/api_service.dart';
import 'package:aman_mobile/src/core/services/notification_services.dart';
import 'package:flutter_timezone/flutter_timezone.dart';
import 'package:intl/intl.dart';
import 'package:timezone/data/latest_all.dart' as tz;
import 'package:timezone/timezone.dart' as tz;

// @pragma('vm:entry-point')
// void callbackDispatcher() {
//   Workmanager().executeTask(
//     (taskName, inputData) async {
//       try {
//         schedulePrayerNotifications();
//         return Future.value(true);
//       } catch (e) {
//         log('Error in work manager: $e');
//         return Future.value(false);
//       }
//     },
//   );
// }

// void initWorkManager() {
//   // Initializing work manager
//   Workmanager().initialize(callbackDispatcher, isInDebugMode: kDebugMode);

//   // Registering daily prayer time api calling and scheduling notification task
//   String dailyPrayerTimeTask = ServiceConstants.dailyPrayerTimeTask;
//   Workmanager().registerOneOffTask(
//     dailyPrayerTimeTask,
//     dailyPrayerTimeTask,
//     // frequency: const Duration(minutes: 15),
//     existingWorkPolicy: ExistingWorkPolicy.replace,
//     inputData: {'Response': 'Success'},
//     constraints: Constraints(
//       networkType: NetworkType.connected,
//       requiresBatteryNotLow: false,
//       requiresCharging: false,
//       requiresDeviceIdle: false,
//       requiresStorageNotLow: false,
//     ),
//   );
// }

Future<void> schedulePrayerNotifications() async {
  final notiService = NotiServices();
  final calendar = await ApiService.fetchTimingsForTwoWeeks();
  await notiService.cancelAllNoti();
  int id = 1;

  if (calendar.isNotEmpty) {
    for (var dailyPrayer in calendar) {
      final year = int.tryParse(dailyPrayer.date!.gregorian.year);
      final month = dailyPrayer.date?.gregorian.month['number'] ?? 1;
      final day = int.tryParse(dailyPrayer.date!.gregorian.day);
      final timings = dailyPrayer.timings?.toJson() ?? {};
      // Removing sunrise from timings
      timings.remove('Sunrise');

      tz.initializeTimeZones();
      final localTimezone = await FlutterTimezone.getLocalTimezone();
      tz.setLocalLocation(tz.getLocation(localTimezone));

      for (var key in timings.keys) {
        final now = DateTime.now();
        final utcTimeStr = timings[key];

        // Extract the time part before (UTC)
        String time = utcTimeStr.split(' ')[0];

        // Split hours and minutes
        List<String> parts = time.split(':');
        int hours = int.parse(parts[0]);
        int minutes = int.parse(parts[1]);

        // Create UTC DateTime
        final utcTime = DateTime.utc(
            year ?? now.year, month, day ?? now.day, hours, minutes);

        // Convert to local timezone
        final localTime = tz.TZDateTime.from(utcTime, tz.local);

        // Format for display
        final convertedTime = DateFormat('hh:mm a').format(localTime);

        final title = 'Pray $key now! $convertedTime';
        final body = 'Perform Salah and record to earn rewards';

        // log('Prayer: $key, UTC: $utcTimeStr, Local: $convertedTime');

        if (localTime.isAfter(now)) {
          // Scheduling each prayer notification
          notiService.scheduleNoti(
              id: id++, title: title, body: body, time: localTime);
        }
      }
    }
  }
  await notiService.getPendingNoti();
}
