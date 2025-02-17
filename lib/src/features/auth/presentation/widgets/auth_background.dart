import 'package:aman_mobile/src/core/helper/responsive_helper.dart';
import 'package:aman_mobile/src/core/styles/app_colors.dart';
import 'package:aman_mobile/src/core/utils/constants/app_assets.dart';
import 'package:aman_mobile/src/core/common/k_back_button.dart';
import 'package:flutter/material.dart';

class AuthBackground extends StatelessWidget {
  final Scaffold child;
  final bool enablaBackBtn;

  const AuthBackground({
    super.key,
    required this.child,
    this.enablaBackBtn = false,
  });

  @override
  Widget build(BuildContext context) {
    double w = ResponsiveHelper.getWidth(context);
    return Container(
      color: AppColors.green,
      child: Stack(
        children: [
          // Background Image
          Positioned(
            top: 40,
            bottom: 0,
            left: -w - 40,
            child: IgnorePointer(
              child: Transform.rotate(
                angle: 1.57,
                child: Transform.scale(
                  scale: 1.6,
                  child: Opacity(
                    opacity: 0.5,
                    child: Image.asset(AppAssets.artBoard),
                  ),
                ),
              ),
            ),
          ),

          // Foreground child widget
          child,
          if (enablaBackBtn) const KBackButton(),
        ],
      ),
    );
  }
}
