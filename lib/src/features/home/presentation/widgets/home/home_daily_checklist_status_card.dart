import 'package:aman_mobile/src/core/router/app_router_constants.dart';
import 'package:aman_mobile/src/core/styles/app_colors.dart';
import 'package:aman_mobile/src/core/utils/constants/app_constants.dart';
import 'package:aman_mobile/src/core/utils/constants/app_icons.dart';
import 'package:iconify_flutter/iconify_flutter.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class HomeDailyChecklistStatusCard extends StatelessWidget {
  const HomeDailyChecklistStatusCard({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Get.toNamed(AppRouterConstants.dailyChecklist);
      },
      child: Container(
        padding: EdgeInsets.fromLTRB(16, 12, 16, 12),
        width: double.infinity,
        decoration: BoxDecoration(
          color: AppColors.green,
          borderRadius: BorderRadius.circular(10),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Text(
                  'Complete Daily Checklist',
                  style: Theme.of(context)
                      .textTheme
                      .labelLarge
                      ?.copyWith(color: AppColors.white),
                ),
                Spacer(),
                Iconify(
                  AppIcons.arrowRight,
                  size: 12,
                  color: AppColors.white,
                )
              ],
            ),
            vSpace12,
            LinearProgressIndicator(
              value: 0.3,
              color: AppColors.white,
              backgroundColor: AppColors.lightGreen,
            ),
            vSpace8,
            Text(
              '0 out of 7 Completed',
              style: Theme.of(context)
                  .textTheme
                  .bodySmall
                  ?.copyWith(color: AppColors.white.withValues(alpha: 0.6)),
            )
          ],
        ),
      ),
    );
  }
}
