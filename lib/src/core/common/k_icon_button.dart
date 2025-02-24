import 'package:aman_mobile/src/core/styles/app_colors.dart';
import 'package:iconify_flutter/iconify_flutter.dart';
import 'package:flutter/material.dart';

class KIconButton extends StatelessWidget {
  final String icon;
  final bool gradient;
  final void Function()? onPressed;
  final double iconSize;
  final Color? color;
  final Color? bgColor;
  final EdgeInsets? padding;

  const KIconButton({
    super.key,
    required this.icon,
    this.gradient = false,
    this.onPressed,
    this.iconSize = 24,
    this.color,
    this.bgColor,
    this.padding,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: bgColor,
        gradient: gradient
            ? LinearGradient(
                colors: [AppColors.green, AppColors.black],
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
              )
            : null,
      ),
      child: IconButton(
        style: IconButton.styleFrom(
          padding: padding,
          minimumSize: padding != null ? Size(0, 0) : null,
          tapTargetSize: MaterialTapTargetSize.shrinkWrap,
        ),
        onPressed: onPressed,
        icon: Iconify(
          icon,
          size: iconSize,
          color:
              color ?? (gradient ? AppColors.lightGreen : AppColors.darkGreen),
        ),
      ),
    );
  }
}
