import 'package:aman_mobile/src/features/profile/data/models/reward_model.dart';

abstract class UserRemoteDataSource {
  Future<RewardModel?> fetchRewards();
}
