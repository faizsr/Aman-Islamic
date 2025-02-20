import 'dart:developer';

import 'package:aman_mobile/src/core/services/permission_service.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:flutter_timezone/flutter_timezone.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:timezone/data/latest_all.dart' as tz;
import 'package:timezone/timezone.dart' as tz;

class NotificationServices {
  static final NotificationServices _instance =
      NotificationServices._interval();

  factory NotificationServices() {
    return _instance;
  }

  NotificationServices._interval();

  final _notificationPlugin = FlutterLocalNotificationsPlugin();
  final permissionService = PermissionService();

  Future<void> init() async {
    var permission = Permission.notification;
    var result = await permissionService.checkPermissionStatus(permission);
    if (result == PermissionStatus.denied) {
      log('Notification Denied');
    } else if (result == PermissionStatus.permanentlyDenied) {
      log('Notification Denied Forever');
    }

    // Intializing Flutter Timezone
    final timezone = await FlutterTimezone.getLocalTimezone();
    tz.initializeTimeZones();
    tz.setLocalLocation(tz.getLocation(timezone));
    log('Local: ${tz.local}');

    // Android Notification Settings
    const initializationSettingsAndroid =
        AndroidInitializationSettings('@mipmap/ic_launcher');

    // iOS Notification Settings
    const initializationSettingsIOS = DarwinInitializationSettings(
      requestSoundPermission: true,
      requestBadgePermission: true,
      requestAlertPermission: true,
    );

    // Initialization Settings
    const initializationSettings = InitializationSettings(
      android: initializationSettingsAndroid,
      iOS: initializationSettingsIOS,
    );

    await _notificationPlugin.initialize(initializationSettings);
  }

  Future<void> scheduleNotification({
    required int id,
    required String title,
    required String body,
    required DateTime time,
  }) async {
    tz.initializeTimeZones();
    tz.setLocalLocation(tz.getLocation('UTC'));
    // final now = DateTime.now();
    // final testTime =
    //     DateTime(now.year, now.month, now.day, now.hour, now.minute + 1);
    tz.TZDateTime scheduledTime = tz.TZDateTime.from(time, tz.local);
    log('Id: $id Scheduled Time: $scheduledTime (TZ) $time (DateTime)');

    try {
      final notificationDetails = _notificationDetails();
      await _notificationPlugin.zonedSchedule(
        id,
        title,
        body,
        scheduledTime,
        notificationDetails,
        androidScheduleMode: AndroidScheduleMode.alarmClock,
        matchDateTimeComponents: DateTimeComponents.time,
        uiLocalNotificationDateInterpretation:
            UILocalNotificationDateInterpretation.absoluteTime,
      );
    } catch (e) {
      log('Error in scheduling notification: $e');
    }
  }

  NotificationDetails _notificationDetails() {
    return const NotificationDetails(
      android: AndroidNotificationDetails(
        'prayer_time_noti',
        'Prayer Times',
        channelDescription: 'Alerts for salah',
        importance: Importance.max,
        priority: Priority.high,
        playSound: true,
        sound: RawResourceAndroidNotificationSound('adhan_call_to_prayer'),
        actions: [
          AndroidNotificationAction('pray_now', 'Pray Now'),
        ],
        enableVibration: true,
      ),
    );
  }
}
