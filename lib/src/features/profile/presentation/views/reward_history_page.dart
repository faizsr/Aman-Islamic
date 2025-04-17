import 'package:aman_mobile/src/core/common/custom_appbar.dart';
import 'package:aman_mobile/src/core/common/k_circular_loading.dart';
import 'package:aman_mobile/src/core/styles/app_colors.dart';
import 'package:aman_mobile/src/core/utils/constants/app_constants.dart';
import 'package:aman_mobile/src/features/auth/presentation/controllers/auth_controller.dart';
import 'package:aman_mobile/src/features/profile/data/models/reward_model.dart';
import 'package:aman_mobile/src/features/profile/presentation/controllers/user_controller.dart';
import 'package:aman_mobile/src/features/profile/presentation/widgets/reward_card.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

class RewardHistoryPage extends StatefulWidget {
  const RewardHistoryPage({super.key});

  @override
  State<RewardHistoryPage> createState() => _RewardHistoryPageState();
}

class _RewardHistoryPageState extends State<RewardHistoryPage> {
  final userCtlr = Get.find<UserController>();
  final authCtlr = Get.find<AuthController>();

  @override
  void initState() {
    userCtlr.fetchRewards(authCtlr.loggedInStatus.value);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      return Scaffold(
        appBar: CustomAppbar(
          title: 'Reward History',
          centerTitle: true,
          border: userCtlr.isLoading.value ? true : false,
          bgColor: Theme.of(context).primaryColor,
        ),
        body: Builder(builder: (context) {
          var rewardsForMonth = userCtlr.reward.value.rewardsForMonth;
          var rewardsForToday = userCtlr.reward.value.rewardsForToday;
          if (userCtlr.isLoading.value) {
            return KCircularLoading();
          }
          if (rewardsForMonth.isEmpty && rewardsForToday.isEmpty) {
            return Center(child: Text('No history found'));
          }
          return ListView(
            shrinkWrap: true,
            children: [
              if (rewardsForToday.isNotEmpty) buildListview(rewardsForToday),
              if (rewardsForMonth.isNotEmpty) buildListview(rewardsForMonth),
            ],
          );
        }),
      );
    });
  }

  Widget buildListview(List<RewardDataModel> list) {
    final now = DateTime.now();
    final today = DateTime.utc(now.year, now.month, now.day);
    final completedDate = list.first.completedDate ?? DateTime.now();
    final day = completedDate.day;
    final month = DateFormat.MMMM().format(completedDate);
    final year = completedDate.year;
    final isToday = completedDate == today;
    return Column(
      children: [
        if (list.isNotEmpty && !isToday) buildSeparatorText('$month $year'),
        if (list.isNotEmpty && isToday)
          buildSeparatorText('$day-${month.substring(0, 3)}-$year'),
        ListView.separated(
          shrinkWrap: true,
          itemCount: list.length,
          physics: const NeverScrollableScrollPhysics(),
          separatorBuilder: (context, index) => separator3,
          itemBuilder: (context, index) {
            final reward = list[index];
            return RewardCard(reward: reward);
          },
        ),
      ],
    );
  }

  Container buildSeparatorText(String text) {
    return Container(
      padding: EdgeInsets.fromLTRB(12, 4, 16, 4),
      width: double.infinity,
      color: AppColors.green.withValues(alpha: 0.1),
      child: Text(text),
    );
  }
}
