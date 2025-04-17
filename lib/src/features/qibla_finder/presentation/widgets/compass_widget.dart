import 'package:aman_mobile/src/core/styles/app_colors.dart';
import 'package:aman_mobile/src/core/utils/constants/app_assets.dart';
import 'package:flutter/material.dart';

class CompassWidget extends StatelessWidget {
  const CompassWidget({
    super.key,
    required this.isMecca,
  });

  final bool isMecca;

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Container(
          decoration: BoxDecoration(
            border: isMecca
                ? Border.all(
                    color: Colors.yellow,
                    strokeAlign: -2,
                    width: 4,
                  )
                : null,
            shape: BoxShape.circle,
            boxShadow: [
              BoxShadow(
                blurRadius: 30,
                color: AppColors.black.withValues(alpha: 0.4),
              )
            ],
          ),
        ),
        Image.asset(
          AppAssets.compass,
          fit: BoxFit.cover,
        ),
      ],
    );
  }
}
