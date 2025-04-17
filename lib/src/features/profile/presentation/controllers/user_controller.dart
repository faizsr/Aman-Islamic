import 'package:aman_mobile/src/features/profile/data/models/reward_model.dart';
import 'package:aman_mobile/src/features/profile/domain/usecases/fetch_rewards_usecase.dart';
import 'package:aman_mobile/src/features/profile/domain/usecases/get_app_theme_usecase.dart';
import 'package:aman_mobile/src/features/profile/domain/usecases/save_app_theme_usecase.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class UserController extends GetxController {
  final FetchRewardsUsecase fetchRewardsUsecase;
  final GetAppThemeUsecase getAppThemeUsecase;
  final SaveAppThemeUsecase saveAppThemeUsecase;

  UserController({
    required this.fetchRewardsUsecase,
    required this.getAppThemeUsecase,
    required this.saveAppThemeUsecase,
  });

  @override
  void onInit() async {
    await getAppTheme();
    super.onInit();
  }

  Rx<RewardModel> reward = RewardModel().obs;
  RxBool isLoading = RxBool(false);

  Rx<ThemeMode> selectedTheme = (ThemeMode.system).obs;

  void fetchRewards([bool isLoggedIn = false]) async {
    isLoading(true);
    if (isLoggedIn) {
      final result = await fetchRewardsUsecase.call();
      if (result != null) reward.value = result;
    } else {
      reward.value = RewardModel();
    }
    isLoading(false);
  }

  void selectTheme(ThemeMode theme) async {
    selectedTheme.value = theme;
    await saveAppThemeUsecase.call(selectedTheme.value.name);
  }

  Future<void> getAppTheme() async {
    final theme = await getAppThemeUsecase.call();
    if (theme == 'light') {
      selectedTheme.value = ThemeMode.light;
    } else if (theme == 'dark') {
      selectedTheme.value = ThemeMode.dark;
    } else {
      selectedTheme.value = ThemeMode.system;
    }
  }
}
