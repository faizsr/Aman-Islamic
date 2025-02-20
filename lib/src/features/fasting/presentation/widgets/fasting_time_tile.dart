import 'package:aman_mobile/src/core/helper/date_helper.dart';
import 'package:aman_mobile/src/core/styles/app_colors.dart';
import 'package:aman_mobile/src/core/styles/app_textstyles.dart';
import 'package:flutter/material.dart';

class FastingTimeTile extends StatelessWidget {
  const FastingTimeTile({
    super.key,
    required this.time,
    required this.title,
  });

  final String time;
  final String title;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        padding: EdgeInsets.all(22),
        decoration: BoxDecoration(
          color: AppColors.lightGreen.withValues(alpha: 0.1),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Column(
          children: [
            Text(
              convert24To12Format(time),
              style: AppTextstyles.subTitlemd,
            ),
            Text(
              title,
              style: Theme.of(context)
                  .textTheme
                  .bodyMedium
                  ?.copyWith(color: AppColors.black.withValues(alpha: 0.6)),
            ),
          ],
        ),
      ),
    );
  }
}
