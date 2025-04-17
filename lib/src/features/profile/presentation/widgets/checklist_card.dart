import 'package:aman_mobile/src/core/common/k_check_box.dart';
import 'package:aman_mobile/src/core/router/app_router_constants.dart';
import 'package:aman_mobile/src/core/styles/app_colors.dart';
import 'package:aman_mobile/src/core/utils/constants/app_assets.dart';
import 'package:aman_mobile/src/core/utils/constants/app_constants.dart';
import 'package:aman_mobile/src/features/auth/presentation/controllers/auth_controller.dart';
import 'package:aman_mobile/src/features/profile/presentation/controllers/user_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconify_flutter/iconify_flutter.dart';

class ChecklistCard extends StatelessWidget {
  const ChecklistCard({
    super.key,
    required this.icon,
    required this.title,
    required this.points,
    required this.isCheck,
    required this.action,
  });

  final String icon;
  final String title;
  final num points;
  final bool isCheck;
  final String action;

  @override
  Widget build(BuildContext context) {
    final userCtlr = Get.find<UserController>();
    final authCtlr = Get.find<AuthController>();

    return Container(
      padding: EdgeInsets.all(12),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8),
        color: AppColors.green.withValues(alpha: 0.1),
      ),
      child: Row(
        children: [
          Container(
            height: 40,
            width: 40,
            padding: EdgeInsets.all(6),
            decoration: BoxDecoration(
              border: Border.all(
                color: AppColors.green.withValues(alpha: 0.2),
              ),
              borderRadius: BorderRadius.circular(6),
            ),
            child: Iconify(
              icon,
              color: AppColors.green,
            ),
          ),
          hSpace12,
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title),
              vSpace4,
              Row(
                children: [
                  SizedBox(
                    width: 14,
                    height: 14,
                    child: Image.asset(AppAssets.pointCoin),
                  ),
                  hSpace4,
                  Text(
                    '+$points Iman Points',
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: Theme.of(context)
                            .textTheme
                            .bodySmall!
                            .color!
                            .withValues(alpha: 0.7)),
                  ),
                ],
              )
            ],
          ),
          Spacer(),
          Obx(() {
            bool isCheck = false;
            final todaysReward = userCtlr.reward.value.rewardsForToday;
            for (var reward in todaysReward) {
              if (reward.action == action) isCheck = true;
            }
            return KCheckBox(
              check: isCheck,
              onPress: () {
                if (!authCtlr.loggedInStatus.value) {
                  Get.toNamed(AppRouterConstants.signInEmail);
                }
              },
            );
          }),
        ],
      ),
    );
  }
}
