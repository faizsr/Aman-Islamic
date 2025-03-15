import 'package:aman_mobile/src/features/calendar/data/models/calendar_day_model.dart';

abstract class CalendarRemoteDataSource {
  Future<CalendarModel?> fetchByYear(String year);
}
