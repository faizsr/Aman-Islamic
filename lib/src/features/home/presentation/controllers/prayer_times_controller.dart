import 'dart:async';
import 'dart:developer';

import 'package:aman_mobile/src/core/helper/date_helper.dart';
import 'package:aman_mobile/src/features/calendar/data/models/calendar_day_model.dart';
import 'package:aman_mobile/src/features/calendar/domain/usecases/fetch_calendar_by_year_usecase.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class PrayerTimesController extends GetxController {
  final FetchCalendarByYearUsecase fetchCalendarByYearUsecase;

  PrayerTimesController({required this.fetchCalendarByYearUsecase});

  RxList<DailyPrayer> daysList = <DailyPrayer>[].obs;
  Rx<DailyPrayer> currentDay = DailyPrayer().obs;
  int _todaysIndex = 0;
  RxInt currentDayIndex = 0.obs;
  RxBool isToday = RxBool(true);

  RxInt totalDays = 0.obs;

  Rx<PageController> pageController = PageController().obs;
  RxInt initialPage = RxInt(0);

  RxString nextPrayerName = RxString('');
  RxString nextPrayerTime = RxString('');

  Timer? _timer;
  RxString timeUntilNextPrayer = RxString('00:00:00');

  RxBool isLoading = RxBool(false);

  @override
  void onInit() {
    getCurrentYearTotalDays();
    fetchCurrentYearPrayerTimes();
    super.onInit();
  }

  void getCurrentYearTotalDays() {
    final now = DateTime.now();
    final start = DateTime(now.year, 1, 1);
    final end = DateTime(now.year, 12, 31);
    totalDays.value = end.difference(start).inDays + 1;
    currentDayIndex.value = now.difference(start).inDays;
    _todaysIndex = currentDayIndex.value;
    log('Total Days: $totalDays, Current Day Index: $currentDayIndex');
  }

  void fetchCurrentYearPrayerTimes() async {
    isLoading(true);
    final result = await fetchCalendarByYearUsecase.call('2025');
    if (result != null) {
      for (var i = 1; i <= 12; i++) {
        final monthPrayerList = result.monthlyPrayers['$i'];
        if (monthPrayerList != null) daysList.addAll(monthPrayerList);
      }
    }
    log('Days Length: ${daysList.length}');
    isLoading(false);
    getTodaysCalendar();
    _startMonitoring();
  }

  void getTodaysCalendar([bool today = false]) async {
    int index = 0;
    if (today) {
      isToday(true);
      index = _todaysIndex;
    } else {
      index = currentDayIndex.value;
    }
    initialPage.value = index;
    currentDay.value = daysList[index];
    if (pageController.value.hasClients) {
      pageController.value.animateToPage(
        index,
        curve: Curves.ease,
        duration: Duration(microseconds: 400),
      );
    } else {
      pageController.value = PageController(initialPage: index);
    }
  }

  void changeDate(int index) {
    index == _todaysIndex ? isToday(true) : isToday(false);
    if (index >= 0 && index < daysList.length) {
      currentDayIndex.value = index;
      initialPage.value = currentDayIndex.value;
      if (pageController.value.hasClients) {
        pageController.value.animateToPage(
          index,
          curve: Curves.ease,
          duration: Duration(milliseconds: 400),
        );
      }
      currentDay.value = daysList[index];
    }
  }

  void _startMonitoring() async {
    _timer?.cancel();
    final nextPrayer = _getNextPrayerTime();
    _updateCountdown(await nextPrayer);
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) async {
      _updateCountdown(await nextPrayer);
    });
  }

  void _updateCountdown(DateTime nextPrayer) async {
    final now = DateTime.now();
    final ishaTime = currentDay.value.timings!.isha;
    final isha = convertToDateTime(ishaTime!);

    // If Isha is over showing fajr time
    if (isha.isBefore(now)) {
      final newDayPrayerTime = daysList[currentDayIndex.value + 1];
      final fajrTime = newDayPrayerTime.timings!.fajr;
      final year = int.parse(newDayPrayerTime.date!.gregorian.year);
      final month = newDayPrayerTime.date!.gregorian.month['number'];
      final day = int.parse(newDayPrayerTime.date!.gregorian.day);
      nextPrayer = convertToDateTime(fajrTime!, year, month, day);
      nextPrayerName('Fajr');
      nextPrayerTime(convert24To12Format(fajrTime));
    }

    final difference = nextPrayer.difference(now);

    if (difference.isNegative) {
      _startMonitoring(); // Refresh to get next prayer time
      return;
    }

    // Format the duration as HH:mm:ss
    final hours = difference.inHours.toString().padLeft(2, '0');
    final minutes =
        difference.inMinutes.remainder(60).toString().padLeft(2, '0');
    final seconds =
        difference.inSeconds.remainder(60).toString().padLeft(2, '0');

    timeUntilNextPrayer.value = '$hours:$minutes:$seconds';
  }

  Future<DateTime> _getNextPrayerTime() async {
    final now = DateTime.now();
    DateTime? nextPrayer;
    final prayerTimes = currentDay.value.timings?.toJson() ?? {};

    for (var key in prayerTimes.keys) {
      final time = convertToDateTime(prayerTimes[key]);
      if (time.isAfter(now)) {
        nextPrayer = time;
        nextPrayerName(key);
        nextPrayerTime(convert24To12Format(prayerTimes[key]));
        break;
      }
    }

    if (nextPrayer == null) {
      nextPrayer = convertToDateTime(prayerTimes['Fajr']);
      nextPrayerName('Fajr');
      nextPrayerTime(convert24To12Format(prayerTimes['Fajr']));
    }

    return nextPrayer;
  }
}
