import 'package:aman_mobile/src/core/styles/app_colors.dart';
import 'package:aman_mobile/src/core/styles/app_textstyles.dart';
import 'package:aman_mobile/src/core/utils/constants/app_assets.dart';
import 'package:aman_mobile/src/core/utils/constants/app_constants.dart';
import 'package:aman_mobile/src/features/home/presentation/controllers/home_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class HomeDailyHadithCard extends StatelessWidget {
  const HomeDailyHadithCard({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final homeCtlr = Get.find<HomeController>();

    return Obx(() {
      if (homeCtlr.isLoading.value) {
        return SizedBox.shrink();
      }
      final hadith = homeCtlr.dailyHadith.value;
      // Any network error occurs showing empty widget
      if (hadith.id == 0) return SizedBox.shrink();

      return Container(
        width: double.infinity,
        decoration: BoxDecoration(
          color: Color(0xFFE7EFEE),
          boxShadow: [BoxShadow(color: AppColors.green, offset: Offset(4, 6))],
          borderRadius: BorderRadius.circular(10),
        ),
        child: Stack(
          children: [
            Positioned(
              right: -35,
              bottom: -40,
              child: Image.asset(
                AppAssets.hadith2,
                height: 140,
                width: 140,
                color: AppColors.teal.withValues(alpha: 0.4),
              ),
            ),
            Padding(
              padding: EdgeInsets.fromLTRB(16, 12, 16, 12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Hadith for the day',
                    style: AppTextstyles.subTitlemd.copyWith(
                      color: AppColors.darkGreen,
                    ),
                  ),
                  vSpace4,
                  Text(
                    '"${hadith.hadithEn}"',
                    style: TextStyle(color: AppColors.darkGreen),
                  ),
                ],
              ),
            ),
          ],
        ),
      );
    });
  }
}
