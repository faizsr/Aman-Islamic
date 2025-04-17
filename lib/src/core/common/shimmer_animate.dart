import 'package:aman_mobile/src/core/styles/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';

class ShimmerAnimate extends StatelessWidget {
  const ShimmerAnimate({
    super.key,
    required this.child,
    this.delay,
  });

  final Duration? delay;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return child
        .animate(
          onPlay: (controller) => controller.repeat(),
        )
        .shimmer(
          padding: 0,
          duration: 1500.ms,
          delay: delay ?? 500.ms,
          color: AppColors.white,
        );
  }
}
