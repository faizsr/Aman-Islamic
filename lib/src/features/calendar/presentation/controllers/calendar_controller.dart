import 'package:aman_mobile/src/features/calendar/data/models/calendar_day_model.dart';
import 'package:aman_mobile/src/features/calendar/domain/usecases/fetch_calendar_by_year_usecase.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

class CalendarController extends GetxController {
  final FetchCalendarByYearUsecase fetchCalendarByYearUsecase;

  CalendarController({required this.fetchCalendarByYearUsecase});

  Rx<CalendarModel> calendar = CalendarModel().obs;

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

  Future<void> fetchByYear([bool loading = true]) async {
    if (loading) isLoading(true);
    final result = await fetchCalendarByYearUsecase.call('2025');
    if (result != null) calendar.value = result;
    selectDate(null, true);
    if (loading) isLoading(false);
  }

  List<DailyPrayer?> getExtentedCalendar(List<DailyPrayer> monthlyCalendar) {
    final extendedCalendar = List<DailyPrayer?>.from(monthlyCalendar);

    final firstDayOfMonth = extendedCalendar.isNotEmpty
        ? extendedCalendar[0]!.date?.gregorian.weekday['en'] ?? 'Sunday'
        : 'Sunday';

    int offset = _getWeekdayOffset(firstDayOfMonth);

    for (int i = 0; i < offset; i++) {
      extendedCalendar.insert(0, null);
    }

    while (extendedCalendar.length < 35) {
      extendedCalendar.add(null);
    }

    return extendedCalendar;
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

  void selectDate([
    DailyPrayer? day,
    bool onInitial = false,
    bool onPageChange = false,
  ]) {
    final now = DateTime.now();
    final formattedNow = DateFormat('dd-MM-yyyy').format(now);

    if (onInitial) {
      final monthlyCalendar = calendar.value.monthlyPrayers['${now.month}'];
      if (monthlyCalendar != null && monthlyCalendar.isNotEmpty) {
        currentDay.value = monthlyCalendar.firstWhere(
          (e) => e.date?.gregorian.date == formattedNow,
        );
        monthData.value = currentDay.value;
      }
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
    final monthlyCalendar = calendar.value.monthlyPrayers['${now.month}'];
    if (monthlyCalendar != null && monthlyCalendar.isNotEmpty) {
      currentDay.value = monthlyCalendar.firstWhere(
        (e) => e.date?.gregorian.date == formattedNow,
      );
    }
    monthData.value = currentDay.value;
  }

  void init() {
    if (currentDay.value.timings == null) {
      currentDay.value = tempDay;
      monthData.value = currentDay.value;
    }
  }
}
