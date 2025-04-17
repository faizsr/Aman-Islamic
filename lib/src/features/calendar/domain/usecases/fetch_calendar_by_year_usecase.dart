import 'package:aman_mobile/src/features/calendar/data/models/calendar_day_model.dart';
import 'package:aman_mobile/src/features/calendar/domain/repositories/calendar_repository.dart';

class FetchCalendarByYearUsecase {
  final CalendarRepository calendarRepository;

  FetchCalendarByYearUsecase({
    required this.calendarRepository,
  });

  Future<CalendarModel?> call(String year, [bool local = false]) async {
    return await calendarRepository.fetchByYear(year, local);
  }
}
