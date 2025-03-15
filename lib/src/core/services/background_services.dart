import 'package:aman_mobile/src/core/helper/date_helper.dart';
import 'package:aman_mobile/src/core/services/api_service.dart';
import 'package:aman_mobile/src/core/services/notification_services.dart';

Future<void> schedulePrayerNotifications() async {
  final notiService = NotiServices();
  final calendar = await ApiService.fetchTimingsForTwoWeeks();
  await notiService.cancelAllNoti();
  int id = 1;

  if (calendar.isNotEmpty) {
    for (var dailyPrayer in calendar) {
      final timings = dailyPrayer.timings?.toJson() ?? {};
      final timezone = dailyPrayer.meta!.timezone;
      // Removing sunrise from timings
      timings.remove('Sunrise');

      for (var key in timings.keys) {
        final now = DateTime.now();
        final time = timings[key];
        final localTime = convertToLocalTime(time, timezone);
        final dateTime = convertToDateTime(localTime, dailyPrayer);

        final title = 'Pray $key now! $localTime';
        final body = 'Perform Salah and record to earn rewards';

        if (dateTime.isAfter(now)) {
          // Scheduling each prayer notification
          notiService.scheduleNoti(
              id: id++, title: title, body: body, time: dateTime);
        }
      }
    }
  }
  await notiService.getPendingNoti();
}
