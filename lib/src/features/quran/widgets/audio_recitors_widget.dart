import 'package:aman_mobile/src/core/common/k_icon_button.dart';
import 'package:aman_mobile/src/core/helper/responsive_helper.dart';
import 'package:aman_mobile/src/core/styles/app_colors.dart';
import 'package:aman_mobile/src/core/styles/app_textstyles.dart';
import 'package:aman_mobile/src/core/utils/constants/app_constants.dart';
import 'package:aman_mobile/src/core/utils/constants/app_icons.dart';
import 'package:flutter/material.dart';

class AudioRecitorsWidget extends StatelessWidget {
  const AudioRecitorsWidget({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 4, 8, 4),
          child: Row(
            children: [
              Text(
                'Audio',
                style: AppTextstyles.subTitleLg.copyWith(
                  color: AppColors.black,
                ),
              ),
              const Spacer(),
              KIconButton(
                icon: AppIcons.close,
                iconSize: 30,
                color: AppColors.black,
              )
            ],
          ),
        ),
        separator2,
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
          child: Text(
            'Recitor',
            style: AppTextstyles.subTitlemd.copyWith(
              color: AppColors.black,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          padding: const EdgeInsets.fromLTRB(16, 0, 16, 20),
          child: Row(
            spacing: 16,
            children: List.generate(
              6,
              (index) => buildRecitorCard(context),
            ),
          ),
        )
      ],
    );
  }

  Column buildRecitorCard(BuildContext context) {
    double w = ResponsiveHelper.getWidth(context);

    return Column(
      children: [
        Container(
          height: 140,
          width: w / 3,
          decoration: BoxDecoration(
            color: AppColors.white.withValues(alpha: 0.2),
            borderRadius: BorderRadius.circular(10),
          ),
        ),
        vSpace8,
        Container(
          padding: const EdgeInsets.fromLTRB(8, 4, 8, 4),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [AppColors.darkGreen, AppColors.green],
            ),
            borderRadius: BorderRadius.circular(8),
          ),
          width: w / 3,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Abul Basit Abdus Samad',
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: AppColors.white.withValues(alpha: 0.8),
                    ),
              ),
              vSpace4,
              Text(
                'Arabic',
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: AppColors.white.withValues(alpha: 0.6),
                    ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
