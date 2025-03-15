import 'package:aman_mobile/src/features/calendar/data/models/calendar_day_model.dart';

abstract class CalendarLocalDataSource {
  Future<void> saveCalendar(String year, CalendarModel calendar);
  Future<CalendarModel?> fetchCalendar(String year);
  List<String> fetchAllSavedYears();
}
