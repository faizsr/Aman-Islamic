import 'package:aman_mobile/src/features/profile/data/models/reward_model.dart';

abstract class UserRepository {
  Future<RewardModel?> fetchRewards();
  Future<void> saveAppTheme(String theme);
  Future<String> getAppTheme();
}
