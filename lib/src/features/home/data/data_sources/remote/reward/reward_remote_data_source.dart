import 'package:aman_mobile/src/features/home/data/models/reward_calendar_model.dart';
import 'package:aman_mobile/src/features/profile/data/models/reward_model.dart';

abstract class RewardRemoteDataSource {
  Future<RewardCalendarModel?> addToCalendar(Map<String, dynamic> requestData);
  Future<List<RewardCalendarModel>> getCalendar(DateTime startDate);
  Future<RewardModel?> getRewardHistory(int year, int month);
  Future<void> connectRewardSocket();
  Future<void> disconnectRewardSocket();
  Stream get totalPointsStream;
  bool get isSocketConnected;
}
