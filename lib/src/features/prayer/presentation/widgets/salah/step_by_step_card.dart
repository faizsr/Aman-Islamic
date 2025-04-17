import 'package:aman_mobile/src/core/helper/responsive_helper.dart';
import 'package:aman_mobile/src/core/styles/app_colors.dart';
import 'package:aman_mobile/src/core/utils/constants/app_assets.dart';
import 'package:aman_mobile/src/core/utils/constants/app_constants.dart';
import 'package:flutter/material.dart';

class StepByStepCard extends StatelessWidget {
  const StepByStepCard({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    double w = ResponsiveHelper.getWidth(context);

    final titleStyle = Theme.of(context)
        .textTheme
        .headlineSmall
        ?.copyWith(fontFamily: sfPro, fontWeight: FontWeight.bold);

    return Stack(
      clipBehavior: Clip.none,
      children: [
        Container(
          width: w,
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [
                AppColors.green.withValues(alpha: 0.1),
                AppColors.green.withValues(alpha: 0.4),
              ],
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
            ),
            borderRadius: BorderRadius.circular(10),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Step-by-Step Prayer',
                style: titleStyle,
              ),
              Text(
                'Guide',
                style: titleStyle?.copyWith(
                    color: Theme.of(context).colorScheme.onPrimary),
              ),
              vSpace4,
              SizedBox(
                width: w / 1.9,
                child: Text(
                  'Master the essential steps of Salah with this comprehensive prayer guide according to the Sunnah.',
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: Theme.of(context).colorScheme.onPrimary),
                ),
              ),
              vSpace32,
            ],
          ),
        ),
        Positioned(
          top: -25,
          right: -15,
          child: SizedBox(
            width: w / 1.3,
            height: w / 1.7,
            child: Image.asset(
              AppAssets.salah1,
              fit: BoxFit.contain,
            ),
          ),
        ),
      ],
    );
  }
}
