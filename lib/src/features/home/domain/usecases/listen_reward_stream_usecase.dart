import 'package:aman_mobile/src/features/home/domain/repositories/reward_repository.dart';

class ListenRewardStreamUsecase {
  final RewardRepository rewardRepository;

  ListenRewardStreamUsecase({required this.rewardRepository});

  Stream call() {
    return rewardRepository.totalPointsStream;
  }
}
