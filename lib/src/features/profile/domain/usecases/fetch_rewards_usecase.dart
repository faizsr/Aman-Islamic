import 'package:aman_mobile/src/features/profile/data/models/reward_model.dart';
import 'package:aman_mobile/src/features/profile/domain/repositories/user_repository.dart';

class FetchRewardsUsecase {
  final UserRepository userRepository;

  FetchRewardsUsecase({required this.userRepository});

  Future<RewardModel?> call() async {
    return await userRepository.fetchRewards();
  }
}
