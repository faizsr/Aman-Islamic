import 'package:aman_mobile/src/features/auth/data/data_sources/local/auth_local_data_source.dart';
import 'package:aman_mobile/src/features/home/data/data_sources/remote/reward/reward_remote_data_source.dart';
import 'package:aman_mobile/src/features/home/data/models/reward_calendar_model.dart';
import 'package:aman_mobile/src/features/profile/data/models/reward_model.dart';
import 'package:aman_mobile/src/features/home/domain/repositories/reward_repository.dart';

class RewardRepositoryImpl implements RewardRepository {
  final RewardRemoteDataSource rewardRemoteDataSource;
  final AuthLocalDataSource authLocalDataSource;

  RewardRepositoryImpl({
    required this.rewardRemoteDataSource,
    required this.authLocalDataSource,
  });

  @override
  Future<RewardCalendarModel?> addToCalendar(
    Map<String, dynamic> requestData,
  ) async {
    return await rewardRemoteDataSource.addToCalendar(requestData);
  }

  @override
  Future<List<RewardCalendarModel>> getCalendar(DateTime startDate) async {
    final isLoggedIn = await authLocalDataSource.getSignedInStatus();
    if (isLoggedIn) {
      return await rewardRemoteDataSource.getCalendar(startDate);
    }
    return [];
  }

  @override
  Future<RewardModel?> getRewardHistory(int year, int month) async {
    final isLoggedIn = await authLocalDataSource.getSignedInStatus();
    if (isLoggedIn) {
      return await rewardRemoteDataSource.getRewardHistory(year, month);
    }
    return null;
  }

  @override
  Future<void> connectRewardSocket() async {
    final isLoggedIn = await authLocalDataSource.getSignedInStatus();
    if (isLoggedIn) {
      return await rewardRemoteDataSource.connectRewardSocket();
    }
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
