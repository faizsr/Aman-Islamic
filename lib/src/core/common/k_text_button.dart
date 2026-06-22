import 'dart:io';

import 'package:aman_mobile/src/core/styles/app_colors.dart';
import 'package:aman_mobile/src/core/utils/constants/app_constants.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:iconify_flutter/iconify_flutter.dart';

class KTextButton extends StatelessWidget {
  final Color? bgColor;
  final String icon;
  final String label;
  final bool labelSmall;
  final Color? borderColor;
  final double borderRadius;
  final Color? iconColor;
  final double iconSize;
  final EdgeInsets? padding;
  final FontWeight? labelWeight;
  final void Function()? onPressed;
  final bool labelLarge;
  final bool isLoading;
  final AlignmentGeometry? alignment;
  final IconAlignment? iconAlignment;
  final TextDecoration? decoration;

  const KTextButton({
    super.key,
    this.bgColor,
    this.icon = '',
    this.label = '',
    this.labelSmall = false,
    this.borderRadius = 6,
    this.borderColor,
    this.iconColor,
    this.iconSize = 16,
    this.padding,
    this.labelWeight,
    this.onPressed,
    this.labelLarge = false,
    this.isLoading = false,
    this.alignment,
    this.iconAlignment,
    this.decoration,
  });

  @override
  Widget build(BuildContext context) {
    return TextButton.icon(
      style: TextButton.styleFrom(
        tapTargetSize: MaterialTapTargetSize.shrinkWrap,
        padding: padding ?? const EdgeInsets.fromLTRB(8, 4, 8, 4),
        minimumSize: const Size(0, 0),
        backgroundColor: bgColor,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(borderRadius),
          side: BorderSide(color: borderColor ?? AppColors.transparent),
        ),
        alignment: alignment,
        iconAlignment: iconAlignment,
      ),
      icon: icon.isNotEmpty
          ? Iconify(icon, size: iconSize, color: iconColor)
          : null,
      onPressed: onPressed,
      label: isLoading
          ? Platform.isAndroid
                ? SizedBox(
                    height: 20,
                    width: 20,
                    child: CircularProgressIndicator(
                      color: AppColors.white,
                      strokeWidth: 1,
                    ),
                  )
                : CupertinoActivityIndicator(color: AppColors.white)
          : Text(
              label,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: labelLarge
                  ? Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontFamily: sfPro,
                      color: iconColor ?? AppColors.white,
                      decorationColor: iconColor ?? AppColors.white,
                      decoration: decoration,
                    )
                  : labelSmall
                  ? Theme.of(context).textTheme.bodySmall?.copyWith(
                      fontFamily: sfPro,
                      color: iconColor ?? AppColors.white,
                      decorationColor: iconColor ?? AppColors.white,
                      decoration: decoration,
                    )
                  : Theme.of(context).textTheme.labelLarge?.copyWith(
                      fontFamily: sfPro,
                      color: iconColor ?? AppColors.white,
                      decorationColor: iconColor ?? AppColors.white,
                      fontWeight: labelWeight,
                      decoration: decoration,
                    ),
            ),
    );
  }
}
