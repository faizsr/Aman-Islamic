import 'package:aman_mobile/src/features/profile/data/models/reward_model.dart';
import 'package:aman_mobile/src/features/profile/domain/usecases/fetch_rewards_usecase.dart';
import 'package:get/get.dart';

class UserController extends GetxController {
  final FetchRewardsUsecase fetchRewardsUsecase;

  UserController({required this.fetchRewardsUsecase});

  Rx<RewardModel> reward = RewardModel().obs;
  RxBool isLoading = RxBool(false);

  void fetchRewards() async {
    isLoading(true);
    final result = await fetchRewardsUsecase.call();
    if (result != null) reward.value = result;
    isLoading(false);
  }
}
