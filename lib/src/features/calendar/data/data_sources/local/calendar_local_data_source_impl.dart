import 'package:aman_mobile/src/features/calendar/data/data_sources/local/calendar_db_helper.dart';
import 'package:aman_mobile/src/features/calendar/data/data_sources/local/calendar_local_data_source.dart';
import 'package:aman_mobile/src/features/calendar/data/models/calendar_day_model.dart';

class CalendarLocalDataSourceImpl implements CalendarLocalDataSource {
  final CalendarDbHelper calendarDbHelper;

  CalendarLocalDataSourceImpl({required this.calendarDbHelper});

  @override
  Future<CalendarModel?> fetchCalendar(String year) async {
    return await calendarDbHelper.fetchCalendar(year: year);
  }

  @override
  Future<void> saveCalendar(String year, CalendarModel calendar) async {
    await calendarDbHelper.saveCalendar(year: year, calendar: calendar);
  }

  @override
  List<String> fetchAllSavedYears() {
    return calendarDbHelper.fetchAllSavedYears();
  }
}
