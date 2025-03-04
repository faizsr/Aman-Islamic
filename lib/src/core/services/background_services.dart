import 'dart:developer';

import 'package:aman_mobile/src/core/helper/date_helper.dart';
import 'package:aman_mobile/src/core/services/api_service.dart';
import 'package:aman_mobile/src/core/services/notification_services.dart';
import 'package:aman_mobile/src/core/utils/constants/service_constants.dart';
import 'package:workmanager/workmanager.dart';

@pragma('vm:entry-point')
void callbackDispatcher() {
  log('Calling callback dispatcher');
  final notificationService = NotificationServices();
  Workmanager().executeTask(
    (taskName, inputData) async {
      try {
        final dailyPrayer = await ApiService.fetchTodaysPrayerTimes();
        final timings = dailyPrayer!.timings!.toJson();
        timings.remove('Sunrise');
        log('Timings: ${timings.keys.length}');

        int notificationId = 1;

        for (var key in timings.keys) {
          final time = timings[key];
          log('$key $time');

          final dateTime = convertToDateTime(time);
          final convertedTime = await convert24To12Format2(time);

          notificationService.scheduleNotification(
            id: notificationId++,
            title: 'Pray $key',
            body: 'Time: $convertedTime',
            time: dateTime,
          );
        }

        return Future.value(true);
      } catch (e) {
        log('Error in work manager: $e');
        return Future.value(false);
      }
    },
  );
}

void initWorkManager() {
  log('Initializing background service');
  // Initializing work manager
  Workmanager().initialize(callbackDispatcher, isInDebugMode: true);

  // Registering daily prayer time api calling and scheduling notification task
  String dailyPrayerTimeTask = ServiceConstants.dailyPrayerTimeTask;
  Workmanager().registerPeriodicTask(
    dailyPrayerTimeTask,
    dailyPrayerTimeTask,
    frequency: const Duration(minutes: 15),
    existingWorkPolicy: ExistingWorkPolicy.replace,
    constraints: Constraints(
      networkType: NetworkType.connected,
      requiresBatteryNotLow: false,
      requiresCharging: false,
      requiresDeviceIdle: false,
      requiresStorageNotLow: false,
    ),
  );
}
