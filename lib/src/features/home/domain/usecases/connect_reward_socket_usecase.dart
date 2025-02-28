import 'package:aman_mobile/src/features/home/domain/repositories/reward_repository.dart';

class ConnectRewardSocketUsecase {
  final RewardRepository rewardRepository;

  ConnectRewardSocketUsecase({required this.rewardRepository});

  Future<void> call() async {
    return await rewardRepository.connectRewardSocket();
  }
}
