import 'dart:developer';

import 'package:aman_mobile/src/core/helper/date_helper.dart';
import 'package:aman_mobile/src/features/calendar/data/models/calendar_day_model.dart';
import 'package:aman_mobile/src/features/home/domain/usecases/add_to_calendar_usecase.dart';
import 'package:aman_mobile/src/features/home/domain/usecases/get_calendar_usecase.dart';
import 'package:get/get.dart';

class FastingController extends GetxController {
  final AddToCalendarUsecase addToCalendarUsecase;
  final GetCalendarUsecase getCalendarUsecase;

  FastingController({
    required this.addToCalendarUsecase,
    required this.getCalendarUsecase,
  });

  RxList<DateTime> checkInDays = <DateTime>[].obs;

  void checkIn(DailyPrayer day) async {
    final dateTime = convertToDateTimeFromDayModel(day);
    checkInDays.add(dateTime);
    final requestData = {
      'isFasting': true,
      'createdAt': '$dateTime',
    };
    if (day.date!.hijri.month['en'] == 'Ramaḍān') {
      requestData.addAll({'isRamadan': true});
    }
    log('Request Data To Calendar API: $requestData');
    await addToCalendarUsecase.call(requestData);
  }

  void fetchInitialCheckInDays(DateTime date) async {
    final now = DateTime.now();
    final startDate = DateTime.utc(now.year - 2, 1, 1);
    final rewardCalendar = await getCalendarUsecase.call(startDate);
    if (rewardCalendar.isNotEmpty) {
      for (var calendar in rewardCalendar) {
        if (calendar.createdAt == date && calendar.isFasting) {
          checkInDays.add(date);
        }
      }
    }
  }
}
