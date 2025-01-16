import 'package:aman_mobile/src/core/styles/app_colors.dart';
import 'package:aman_mobile/src/core/styles/app_textstyles.dart';
import 'package:aman_mobile/src/core/utils/constants/app_assets.dart';
import 'package:aman_mobile/src/core/utils/constants/app_constants.dart';
import 'package:aman_mobile/src/core/utils/constants/app_icons.dart';
import 'package:flutter/material.dart';
import 'package:iconify_flutter/iconify_flutter.dart';

class HomePrayerTimeLocationCard extends StatelessWidget {
  const HomePrayerTimeLocationCard({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [AppColors.lightGreen, AppColors.green],
        ),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Stack(
        children: [
          Positioned.fill(
            child: ClipRRect(
              borderRadius: BorderRadius.circular(10),
              child: Opacity(
                opacity: 0.2,
                child: Image.asset(
                  AppAssets.mosque,
                  fit: BoxFit.cover,
                ),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    buildLocationTile(context),
                    const Spacer(),
                    Iconify(
                      AppIcons.settings,
                      color: AppColors.lightGreen,
                      size: 20,
                    ),
                  ],
                ),
                vSpace20,
                buildPrayerTileTile(context),
                vSpace24,
                Row(
                  children: [
                    Text(
                      'Next prayer in 38:10',
                      style: Theme.of(context)
                          .textTheme
                          .labelLarge
                          ?.copyWith(height: 1, color: AppColors.white),
                    ),
                    hSpace12,
                    Expanded(child: separator),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Column buildPrayerTileTile(BuildContext context) {
    return Column(
      children: [
        Text(
          'Magrib',
          style: AppTextstyles.subTitleLg.copyWith(color: AppColors.white),
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              '6:01',
              style: Theme.of(context).textTheme.headlineLarge?.copyWith(
                  color: AppColors.white, fontWeight: FontWeight.bold),
            ),
            Text(
              ' pm',
              style: Theme.of(context).textTheme.headlineLarge?.copyWith(
                  color: AppColors.lightGreen, fontWeight: FontWeight.bold),
            ),
          ],
        ),
      ],
    );
  }

  Container buildLocationTile(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(2),
      decoration: BoxDecoration(
        color: AppColors.green.withValues(alpha: 0.8),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(4),
            decoration: BoxDecoration(
              color: AppColors.lightGreen,
              shape: BoxShape.circle,
            ),
            child: Iconify(
              AppIcons.location,
              size: 14,
            ),
          ),
          hSpace8,
          Text(
            'Mecca, Saudi Arabia',
            style: Theme.of(context)
                .textTheme
                .bodySmall
                ?.copyWith(color: AppColors.white),
          ),
          hSpace8,
        ],
      ),
    );
  }
}
