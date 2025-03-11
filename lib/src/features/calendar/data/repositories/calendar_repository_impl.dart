import 'package:aman_mobile/src/features/calendar/data/data_sources/remote/calendar_remote_data_source.dart';
import 'package:aman_mobile/src/features/calendar/data/models/calendar_day_model.dart';
import 'package:aman_mobile/src/features/calendar/domain/repositories/calendar_repository.dart';

class CalendarRepositoryImpl implements CalendarRepository {
  final CalendarRemoteDataSource calendarRemoteDataSource;

  CalendarRepositoryImpl({required this.calendarRemoteDataSource});

  @override
  Future<CalendarModel?> fetchByYear() async {
    return await calendarRemoteDataSource.fetchByYear();
  }
}
