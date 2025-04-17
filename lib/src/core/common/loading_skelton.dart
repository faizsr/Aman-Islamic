import 'package:aman_mobile/src/core/styles/app_colors.dart';
import 'package:flutter/material.dart';

class LoadingSkelton extends StatelessWidget {
  const LoadingSkelton({
    super.key,
    this.height,
    this.width,
    this.color,
    this.shape = BoxShape.rectangle,
  });

  final double? height, width;
  final Color? color;
  final BoxShape shape;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: height ?? 12,
      width: width,
      decoration: BoxDecoration(
        color: color ?? AppColors.lightGreen.withValues(alpha: 0.1),
        borderRadius: shape == BoxShape.circle
            ? BorderRadius.circular(200)
            : BorderRadius.circular(10),
      ),
    );
  }
}
