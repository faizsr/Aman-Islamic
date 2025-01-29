import 'package:aman_mobile/src/core/styles/app_colors.dart';
import 'package:aman_mobile/src/core/utils/constants/app_constants.dart';
import 'package:aman_mobile/src/core/utils/constants/app_icons.dart';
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
          side: BorderSide(
            color: borderColor ?? AppColors.transparent,
          ),
        ),
      ),
      icon: Iconify(
        icon.isEmpty ? AppIcons.filter : icon,
        size: iconSize,
        color: iconColor,
      ),
      onPressed: () {},
      label: Text(
        label,
        style: labelSmall
            ? Theme.of(context)
                .textTheme
                .bodySmall
                ?.copyWith(fontFamily: sfPro, color: iconColor)
            : Theme.of(context).textTheme.labelLarge?.copyWith(
                fontFamily: sfPro,
                color: iconColor ?? AppColors.white,
                fontWeight: labelWeight),
      ),
    );
  }
}
