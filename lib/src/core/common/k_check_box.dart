import 'package:aman_mobile/src/core/styles/app_colors.dart';
import 'package:aman_mobile/src/core/utils/constants/app_icons.dart';
import 'package:flutter/material.dart';
import 'package:iconify_flutter/iconify_flutter.dart';

class KCheckBox extends StatelessWidget {
  const KCheckBox({
    super.key,
    this.check = false,
    this.disableGesture = false,
    this.onPress,
    this.bgColor,
    this.iconColor,
  });

  final bool check;
  final bool disableGesture;
  final void Function()? onPress;
  final Color? iconColor;
  final Color? bgColor;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: !disableGesture ? onPress : null,
      child: Container(
        color: AppColors.transparent,
        padding: EdgeInsets.all(8),
        child: Container(
          height: 18,
          width: 18,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: bgColor ?? AppColors.darkGreen,
            borderRadius: BorderRadius.circular(6),
          ),
          child: check
              ? Iconify(AppIcons.check, size: 16, color: iconColor)
              : const SizedBox.shrink(),
        ),
      ),
    );
  }
}
