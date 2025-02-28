import 'package:aman_mobile/src/core/styles/app_colors.dart';
import 'package:aman_mobile/src/core/utils/constants/app_constants.dart';
import 'package:flutter/material.dart';

class BulletText extends StatelessWidget {
  final String text;
  final TextStyle? style;
  const BulletText(
    this.text, {
    super.key,
    this.style,
  });

  @override
  Widget build(BuildContext context) {
    final textStyle = style ??
        Theme.of(context).textTheme.bodyMedium?.copyWith(fontFamily: sfPro);

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "•  ",
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: AppColors.lightGreen,
          ),
        ),
        Expanded(child: Text(text, style: textStyle)),
      ],
    );
  }
}
