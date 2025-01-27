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

  const KTextButton({
    super.key,
    this.bgColor,
    this.icon = '',
    this.label = '',
    this.labelSmall = false,
    this.borderRadius = 6,
    this.borderColor,
  });

  @override
  Widget build(BuildContext context) {
    return TextButton.icon(
      style: TextButton.styleFrom(
        tapTargetSize: MaterialTapTargetSize.shrinkWrap,
        padding: const EdgeInsets.fromLTRB(8, 4, 8, 4),
        minimumSize: const Size(0, 0),
        backgroundColor: bgColor,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(borderRadius),
          side: BorderSide(
            color: borderColor ?? AppColors.transparent,
          ),
        ),
      ),
      icon: icon.isNotEmpty ? Iconify(AppIcons.filter, size: 16) : null,
      onPressed: () {},
      label: Text(
        label,
        style: labelSmall
            ? Theme.of(context).textTheme.bodySmall?.copyWith(fontFamily: sfPro)
            : Theme.of(context)
                .textTheme
                .labelLarge
                ?.copyWith(fontFamily: sfPro, color: AppColors.white),
      ),
    );
  }
}
