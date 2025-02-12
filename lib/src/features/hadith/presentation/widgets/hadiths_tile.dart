import 'package:aman_mobile/src/core/styles/app_colors.dart';
import 'package:aman_mobile/src/core/utils/constants/app_constants.dart';
import 'package:aman_mobile/src/features/hadith/data/models/hadith_model.dart';
import 'package:flutter/material.dart';

class HadithsTile extends StatelessWidget {
  const HadithsTile({
    super.key,
    required this.index,
    required this.hadith,
  });

  final int index;
  final HadithModel hadith;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        border: Border.all(
          color: AppColors.teal.withValues(alpha: 0.3),
        ),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(4),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: AppColors.teal.withValues(alpha: 0.3),
            ),
            alignment: Alignment.center,
            child: Text(
              '${index + 1}',
              style: Theme.of(context).textTheme.labelSmall,
            ),
          ),
          vSpace16,
          Text(
            hadith.hadithAr,
            textAlign: TextAlign.end,
            style: const TextStyle(fontSize: 18),
          ),
          vSpace16,
          Text(
            hadith.hadithEn,
            style: Theme.of(context).textTheme.bodyMedium,
          ),
        ],
      ),
    );
  }
}
