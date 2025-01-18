import 'package:aman_mobile/src/core/utils/constants/app_constants.dart';
import 'package:flutter/material.dart';

class BulletText extends StatelessWidget {
  final String text;
  const BulletText(this.text, {super.key});

  @override
  Widget build(BuildContext context) {
    final textStyle =
        Theme.of(context).textTheme.bodyMedium?.copyWith(fontFamily: sfPro);

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text("•  ", style: textStyle),
        Expanded(child: Text(text, style: textStyle)),
      ],
    );
  }
}
