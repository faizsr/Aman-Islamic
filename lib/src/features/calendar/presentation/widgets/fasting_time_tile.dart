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
              time,
              style: AppTextstyles.subTitlemd,
            ),
            Text(
              title,
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: Theme.of(context)
                      .textTheme
                      .labelLarge!
                      .color!
                      .withValues(alpha: 0.7)),
            ),
          ],
        ),
      ),
    );
  }
}
