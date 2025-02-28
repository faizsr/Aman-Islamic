import 'package:aman_mobile/src/features/home/domain/repositories/reward_repository.dart';

class DisconnectRewardSocketUsecase {
  final RewardRepository rewardRepository;

  DisconnectRewardSocketUsecase({required this.rewardRepository});

  Future<void> call() async {
    return await rewardRepository.disconnectRewardSocket();
  }
}
