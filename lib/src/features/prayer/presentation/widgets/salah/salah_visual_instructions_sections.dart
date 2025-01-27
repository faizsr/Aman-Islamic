import 'package:aman_mobile/src/core/styles/app_colors.dart';
import 'package:aman_mobile/src/core/styles/app_textstyles.dart';
import 'package:aman_mobile/src/core/utils/constants/app_constants.dart';
import 'package:flutter/material.dart';

class SalahVisualInstructions extends StatelessWidget {
  const SalahVisualInstructions({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Visual Instructions',
          style: AppTextstyles.subTitlemd.copyWith(color: AppColors.green),
        ),
        vSpace8,
        buildMainVideoTile(
          context: context,
          title: 'How to Perform Salah - Fajr, Dhuhr, Asr, Maghrib, Isha',
          subTitle:
              'A detailed step-by-step video guide for performing all five daily prayers',
        ),
        vSpace12,
        separator3,
        vSpace12,
        Row(
          children: [
            Expanded(
              child: buildMainVideoTile(
                context: context,
                title: 'How to do Salah Prayer?',
                subTitle:
                    'Learn the essential movements and recitations for beginners',
                style: Theme.of(context).textTheme.bodyMedium,
                subTitleMaxLines: 1,
              ),
            ),
            hSpace16,
            Expanded(
              child: buildMainVideoTile(
                context: context,
                title: 'How to do Salah Prayer?',
                subTitle:
                    'Advanced guide: Common mistakes to avoid during prayer',
                style: Theme.of(context).textTheme.bodyMedium,
                subTitleMaxLines: 1,
              ),
            )
          ],
        )
      ],
    );
  }

  Column buildMainVideoTile({
    required BuildContext context,
    required String title,
    required String subTitle,
    TextStyle? style,
    int subTitleMaxLines = 2,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        AspectRatio(
          aspectRatio: 16 / 8,
          child: Container(
            decoration: BoxDecoration(
              color: AppColors.lightGreen.withValues(alpha: 0.2),
              borderRadius: BorderRadius.circular(10),
            ),
          ),
        ),
        vSpace8,
        Text(
          title,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: style?.copyWith(fontFamily: sfPro) ??
              Theme.of(context)
                  .textTheme
                  .titleMedium
                  ?.copyWith(fontFamily: sfPro),
        ),
        vSpace2,
        Text(
          subTitle,
          maxLines: subTitleMaxLines,
          overflow: TextOverflow.ellipsis,
          style: style?.copyWith(
                fontFamily: sfPro,
                color: AppColors.darkGreen.withValues(alpha: 0.6),
              ) ??
              Theme.of(context).textTheme.labelLarge?.copyWith(
                    fontFamily: sfPro,
                    color: AppColors.darkGreen.withValues(alpha: 0.6),
                  ),
        ),
      ],
    );
  }
}
