import 'dart:ui';

import 'package:aman_mobile/src/core/styles/app_colors.dart';
import 'package:flutter/material.dart';

class AuthBgCard extends StatelessWidget {
  const AuthBgCard({super.key, required this.content});

  final Widget content;

  @override
  Widget build(BuildContext context) {
    return Container(
      alignment: Alignment.center,
      margin: const EdgeInsets.symmetric(horizontal: 30, vertical: 20),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(20),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 40, sigmaY: 40),
          child: Container(
            padding: const EdgeInsets.all(30),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: AppColors.white.withValues(alpha: 0.1)),
              color: AppColors.white.withValues(alpha: 0.03),
            ),
            child: content,
          ),
        ),
      ),
    );
  }
}
