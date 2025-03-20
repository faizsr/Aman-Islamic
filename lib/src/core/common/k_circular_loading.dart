import 'package:aman_mobile/src/core/styles/app_colors.dart';
import 'package:flutter/material.dart';

class KCircularLoading extends StatelessWidget {
  const KCircularLoading({
    super.key,
    this.color,
  });

  final Color? color;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: CircularProgressIndicator(
        color: color ?? AppColors.teal,
        strokeWidth: 1.5,
      ),
    );
  }
}
