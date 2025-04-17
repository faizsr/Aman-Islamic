import 'package:aman_mobile/src/features/calendar/data/models/calendar_day_model.dart';

abstract class CalendarRepository {
  Future<CalendarModel?> fetchByYear(String year, bool local);
}
