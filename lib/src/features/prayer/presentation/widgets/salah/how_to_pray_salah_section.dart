import 'package:aman_mobile/src/core/common/bulleted_text.dart';
import 'package:aman_mobile/src/core/styles/app_colors.dart';
import 'package:aman_mobile/src/core/styles/app_textstyles.dart';
import 'package:aman_mobile/src/core/utils/constants/app_assets.dart';
import 'package:aman_mobile/src/core/utils/constants/app_constants.dart';
import 'package:flutter/material.dart';

class HowToPraySalah extends StatelessWidget {
  const HowToPraySalah({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'How to Pray Salah?',
          style: AppTextstyles.subTitlemd
              .copyWith(color: Theme.of(context).colorScheme.onPrimary),
        ),
        vSpace4,
        Container(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 16),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [
                AppColors.green.withValues(alpha: 0.1),
                AppColors.green.withValues(alpha: 0.4),
              ],
              begin: Alignment.bottomCenter,
              end: Alignment.topCenter,
            ),
            borderRadius: BorderRadius.circular(10),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: Image.asset(
                  AppAssets.salah2,
                  scale: 4,
                ),
              ),
              vSpace12,
              Text(
                "To understand Salah, it's essential to know that each prayer consists of rakah (units of prayer). Each rakah follows these key steps:",
                style: Theme.of(context)
                    .textTheme
                    .bodyMedium
                    ?.copyWith(fontFamily: sfPro),
              ),
              vSpace12,
              buildBulletText(
                'Standing upright (Qiyam) while reciting verses from the Quran',
              ),
              vSpace8,
              buildBulletText('Bowing down (Ruku) with hands on knees'),
              vSpace8,
              buildBulletText('Rising back to standing position (Qiyam)'),
              vSpace8,
              buildBulletText(
                'Prostrating (Sujud) with forehead, nose, palms, knees, and toes touching the ground',
              ),
            ],
          ),
        ),
        vSpace16,
        Container(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 16),
          decoration: BoxDecoration(
            color: AppColors.green.withValues(alpha: 0.1),
            borderRadius: BorderRadius.circular(10),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Depending on which prayer you are performing there will be slight differences in how these rakah are performed. Here is how each of the five daily prayers differ from one another:',
                style: Theme.of(context)
                    .textTheme
                    .bodyMedium
                    ?.copyWith(fontFamily: sfPro),
              ),
              vSpace12,
              buildBulletText('Fajr (Dawn prayer) - two rakah'),
              vSpace8,
              buildBulletText('Dhuhr (Noon prayer) - four rakah'),
              vSpace8,
              buildBulletText('Asr (Afternoon prayer) - four rakah'),
              vSpace8,
              buildBulletText('Maghrib (Sunset prayer) - three rakah'),
              vSpace8,
              buildBulletText('Isha (Night prayer) - four rakah'),
            ],
          ),
        ),
      ],
    );
  }

  BulletText buildBulletText(String text) {
    return BulletText(text);
  }
}
