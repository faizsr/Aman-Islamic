import 'package:aman_mobile/src/features/profile/data/models/reward_model.dart';
import 'package:aman_mobile/src/features/home/domain/repositories/reward_repository.dart';

class GetRewardHistoryUsecase {
  final RewardRepository rewardRepository;

  GetRewardHistoryUsecase({required this.rewardRepository});

  Future<RewardModel?> call(int year, int month) async {
    return await rewardRepository.getRewardHistory(year, month);
  }
}
