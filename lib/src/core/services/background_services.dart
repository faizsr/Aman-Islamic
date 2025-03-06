import 'dart:developer';

import 'package:aman_mobile/src/core/helper/date_helper.dart';
import 'package:aman_mobile/src/core/services/api_service.dart';
import 'package:aman_mobile/src/core/services/notification_services.dart';
import 'package:aman_mobile/src/core/utils/constants/service_constants.dart';
import 'package:flutter/foundation.dart';
import 'package:workmanager/workmanager.dart';

@pragma('vm:entry-point')
void callbackDispatcher() {
  Workmanager().executeTask(
    (taskName, inputData) async {
      try {
        schedulePrayerNotifications();
        return Future.value(true);
      } catch (e) {
        log('Error in work manager: $e');
        return Future.value(false);
      }
    },
  );
}

void initWorkManager() {
  // Initializing work manager
  Workmanager().initialize(callbackDispatcher, isInDebugMode: kDebugMode);

  // Registering daily prayer time api calling and scheduling notification task
  String dailyPrayerTimeTask = ServiceConstants.dailyPrayerTimeTask;
  Workmanager().registerOneOffTask(
    dailyPrayerTimeTask,
    dailyPrayerTimeTask,
    // frequency: const Duration(minutes: 15),
    existingWorkPolicy: ExistingWorkPolicy.replace,
    inputData: {'Response': 'Success'},
    constraints: Constraints(
      networkType: NetworkType.connected,
      requiresBatteryNotLow: false,
      requiresCharging: false,
      requiresDeviceIdle: false,
      requiresStorageNotLow: false,
    ),
  );
}

Future<void> schedulePrayerNotifications() async {
  final notiService = NotiServices();
  final dailyPrayer = await ApiService.fetchTodaysPrayerTimes();
  final timings = dailyPrayer!.timings!.toJson();
  // Removing sunrise from timings
  timings.remove('Sunrise');
  // Unique notification id
  int id = 1;

  for (var key in timings.keys) {
    final now = DateTime.now();
    final time = timings[key];
    final dateTime = convertToDateTime(time);
    final convertedTime = await convert24To12Format2(time);
    final title = 'Pray $key now! $convertedTime';
    final body = 'Perform Salah and record to earn rewards';

    if (dateTime.isAfter(now)) {
      // Scheduling each prayer notification
      notiService.scheduleNoti(
          id: id++, title: title, body: body, time: dateTime);
    }
  }
}
