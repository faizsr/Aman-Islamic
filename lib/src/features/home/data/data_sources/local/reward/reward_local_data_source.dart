import 'package:aman_mobile/src/features/home/data/models/reward_calendar_model.dart';

abstract class RewardLocalDataSource {
  Future<RewardCalendarModel?> addToCalendar(Map<String, dynamic> requestData);
  Future<List<RewardCalendarModel>> getCalendar(DateTime startDate);
}
