import 'dart:developer';

import 'package:aman_mobile/src/features/calender/data/models/calender_day_model.dart';
import 'package:aman_mobile/src/features/calender/domain/usecases/fetch_calender_by_year_usecase.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

class CalenderController extends GetxController {
  final FetchCalenderByYearUsecase fetchCalenderByYearUsecase;

  CalenderController({required this.fetchCalenderByYearUsecase});

  Rx<CalenderModel> calender = CalenderModel().obs;

  Rx<DailyPrayer> currentDay = DailyPrayer().obs;
  RxList<String> timings = <String>[].obs;
  Rx<DailyPrayer> monthData = DailyPrayer().obs;

  DailyPrayer tempDay = DailyPrayer();

  final prayerNames = ['Fajr', 'Sunrise', 'Dhuhr', 'Asr', 'Maghrib', 'Isha'];

  RxBool isLoading = RxBool(false);

  @override
  void onInit() {
    fetchByYear();
    super.onInit();
  }

  Future<void> fetchByYear() async {
    isLoading(true);
    final result = await fetchCalenderByYearUsecase.call();
    if (result != null) calender.value = result;
    log('Calander Length: ${calender.value.monthlyPrayers['1']?.length}');
    selectDate(null, true);
    isLoading(false);
  }

  List<DailyPrayer?> getExtentedCalender(List<DailyPrayer> monthlyCalendar) {
    final extendedCalender = List<DailyPrayer?>.from(monthlyCalendar);

    final firstDayOfMonth = extendedCalender.isNotEmpty
        ? extendedCalender[0]!.date?.gregorian.weekday['en'] ?? 'Sunday'
        : 'Sunday';

    int offset = _getWeekdayOffset(firstDayOfMonth);

    for (int i = 0; i < offset; i++) {
      extendedCalender.insert(0, null);
    }

    while (extendedCalender.length < 35) {
      extendedCalender.add(null);
    }

    return extendedCalender;
  }

  int _getWeekdayOffset(String weekday) {
    switch (weekday) {
      case 'Sunday':
        return 0;
      case 'Monday':
        return 1;
      case 'Tuesday':
        return 2;
      case 'Wednesday':
        return 3;
      case 'Thursday':
        return 4;
      case 'Friday':
        return 5;
      case 'Saturday':
        return 6;
      default:
        return 0;
    }
  }

  void selectDate(
      [DailyPrayer? day, bool onInitial = false, bool onPageChange = false]) {
    final now = DateTime.now();
    final formattedNow = DateFormat('dd-MM-yyyy').format(now);

    if (onInitial) {
      final monthlyCalender = calender.value.monthlyPrayers['${now.month}'];
      if (monthlyCalender != null && monthlyCalender.isNotEmpty) {
        currentDay.value = monthlyCalender.firstWhere(
          (e) => e.date?.gregorian.date == formattedNow,
        );
        monthData.value = currentDay.value;
      }
      log('Current Date Map: ${currentDay.value.date?.gregorian.date}');
    }
    if (day != null && onPageChange) {
      monthData.value = day;
    } else if (day != null) {
      currentDay.value = day;
    }
  }

  void disposeValues() {
    final now = DateTime.now();
    final formattedNow = DateFormat('dd-MM-yyyy').format(now);
    final monthlyCalender = calender.value.monthlyPrayers['${now.month}'];
    if (monthlyCalender != null && monthlyCalender.isNotEmpty) {
      currentDay.value = monthlyCalender.firstWhere(
        (e) => e.date?.gregorian.date == formattedNow,
      );
    }
  }

  void init() {
    if (currentDay.value.timings == null) {
      currentDay.value = tempDay;
    }
  }
}
