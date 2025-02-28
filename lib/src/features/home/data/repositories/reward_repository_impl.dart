import 'package:aman_mobile/src/features/home/data/data_sources/remote/reward/reward_remote_data_source.dart';
import 'package:aman_mobile/src/features/home/data/models/reward_calendar_model.dart';
import 'package:aman_mobile/src/features/profile/data/models/reward_model.dart';
import 'package:aman_mobile/src/features/home/domain/repositories/reward_repository.dart';

class RewardRepositoryImpl implements RewardRepository {
  final RewardRemoteDataSource rewardRemoteDataSource;

  RewardRepositoryImpl({required this.rewardRemoteDataSource});

  @override
  Future<RewardCalendarModel?> addToCalender(
      Map<String, dynamic> requestData) async {
    return await rewardRemoteDataSource.addToCalender(requestData);
  }

  @override
  Future<List<RewardCalendarModel>> getCalender(DateTime startDate) async {
    return await rewardRemoteDataSource.getCalender(startDate);
  }

  @override
  Future<RewardModel?> getRewardHistory(int year, int month) async {
    return await rewardRemoteDataSource.getRewardHistory(year, month);
  }

  @override
  Future<void> connectRewardSocket() async {
    return await rewardRemoteDataSource.connectRewardSocket();
  }

  @override
  Future<void> disconnectRewardSocket() async {
    return await rewardRemoteDataSource.disconnectRewardSocket();
  }

  @override
  bool get isSocketConnected => rewardRemoteDataSource.isSocketConnected;

  @override
  Stream get totalPointsStream => rewardRemoteDataSource.totalPointsStream;
}
