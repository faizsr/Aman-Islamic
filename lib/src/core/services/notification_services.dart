import 'dart:developer';

import 'package:aman_mobile/src/core/di/dependency_injection.dart';
import 'package:aman_mobile/src/core/helper/timezone_helper.dart';
import 'package:aman_mobile/src/core/services/permission_service.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:flutter_timezone/flutter_timezone.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:timezone/data/latest_all.dart' as tz;
import 'package:timezone/timezone.dart' as tz;

class NotiServices {
  static final NotiServices _instance = NotiServices._interval();

  factory NotiServices() => _instance;

  NotiServices._interval();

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
    tz.initializeTimeZones();
    final timezone = await FlutterTimezone.getLocalTimezone();
    final sf = await SharedPreferences.getInstance();
    TimezoneHelper(sf).saveTimezone(timezone);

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

  Future<void> scheduleNoti({
    required int id,
    required String title,
    required String body,
    required DateTime time,
    bool fajr = false,
  }) async {
    final timezone = sl<TimezoneHelper>().getTimezone();
    final local = tz.getLocation(timezone);
    tz.TZDateTime scheduledTime = tz.TZDateTime.from(time, local);

    try {
      NotificationDetails notificationDetails = _notiDetails1();
      if (fajr) {
        notificationDetails = _notiDetails2();
      }

      await _notificationPlugin.zonedSchedule(
        id,
        title,
        body,
        scheduledTime,
        notificationDetails,
        androidScheduleMode: AndroidScheduleMode.alarmClock,
        matchDateTimeComponents: DateTimeComponents.dateAndTime,
        uiLocalNotificationDateInterpretation:
            UILocalNotificationDateInterpretation.wallClockTime,
      );
    } catch (e) {
      log('Error in scheduling notificationssss: $e');
    }
  }

  NotificationDetails _notiDetails1() {
    return const NotificationDetails(
      android: AndroidNotificationDetails(
        'prayer_time_noti_1',
        'Prayer Times',
        channelDescription: 'Alerts for salah',
        importance: Importance.max,
        priority: Priority.high,
        playSound: true,
        sound: RawResourceAndroidNotificationSound('adhan_call_to_prayer'),
        actions: [
          AndroidNotificationAction('pray_now', 'Pray Now'),
        ],
        autoCancel: false,
        enableVibration: true,
        audioAttributesUsage: AudioAttributesUsage.alarm,
      ),
    );
  }

  NotificationDetails _notiDetails2() {
    return const NotificationDetails(
      android: AndroidNotificationDetails(
        'prayer_time_noti_2',
        'Prayer Times',
        channelDescription: 'Alerts for salah',
        importance: Importance.max,
        priority: Priority.high,
        playSound: true,
        sound: RawResourceAndroidNotificationSound('adhan_for_fajr'),
        actions: [
          AndroidNotificationAction('pray_now', 'Pray Now'),
        ],
        autoCancel: false,
        enableVibration: true,
        audioAttributesUsage: AudioAttributesUsage.alarm,
      ),
    );
  }

  Future<void> cancelAllNoti() async {
    await getPendingNoti();
    await _notificationPlugin.cancelAll();
    await getPendingNoti();
  }

  Future<void> getPendingNoti() async {
    final list = await _notificationPlugin.pendingNotificationRequests();
    log('Pending Noti Length: ${list.length}');
  }
}
