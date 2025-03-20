import 'package:aman_mobile/src/features/calendar/data/data_sources/local/calendar_local_data_source.dart';
import 'package:aman_mobile/src/features/calendar/data/data_sources/remote/calendar_remote_data_source.dart';
import 'package:aman_mobile/src/features/calendar/data/models/calendar_day_model.dart';
import 'package:aman_mobile/src/features/calendar/domain/repositories/calendar_repository.dart';

class CalendarRepositoryImpl implements CalendarRepository {
  final CalendarRemoteDataSource calendarRemoteDataSource;
  final CalendarLocalDataSource calendarLocalDataSource;

  CalendarRepositoryImpl({
    required this.calendarRemoteDataSource,
    required this.calendarLocalDataSource,
  });

  @override
  Future<CalendarModel?> fetchByYear(String year) async {
    final calendar = await calendarRemoteDataSource.fetchByYear(year);
    // Checking if its empty and calling api and saving
    // if (calendar == null) {
    //   final result = await calendarRemoteDataSource.fetchByYear(year);
    //   if (result != null) {
    //     calendarLocalDataSource.saveCalendar(year, result);
    //     return result;
    //   }
    // }
    return calendar;
  }
}
