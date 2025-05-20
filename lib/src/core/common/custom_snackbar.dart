import 'package:aman_mobile/src/core/styles/app_colors.dart';
import 'package:aman_mobile/src/core/utils/constants/app_constants.dart';
import 'package:aman_mobile/src/core/utils/constants/app_icons.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconify_flutter/iconify_flutter.dart';

enum SnackType { success, failure, info, noInternet }

void showCustomSnackbar({
  required SnackType type,
  String content = '',
  DismissDirection? dismissDirection,
  String? actionText,
  void Function()? onActionPressed,
  Duration duration = const Duration(seconds: 4),
}) {
  Widget? leading;
  if (type == SnackType.success) {
    leading = Iconify(AppIcons.tickCircleFilled, size: 16);
  } else if (type == SnackType.failure) {
    leading = Iconify(AppIcons.error, size: 22);
  } else if (type == SnackType.info) {
    leading = Iconify(AppIcons.info, size: 22);
  } else if (type == SnackType.noInternet) {
    leading = Iconify(AppIcons.noInternet, size: 20);
  }
  if (Get.context != null) {
    ScaffoldMessenger.of(Get.context!).showSnackBar(
      SnackBar(
        duration: duration,
        dismissDirection: dismissDirection,
        behavior: SnackBarBehavior.floating,
        margin: const EdgeInsets.all(15),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(8),
          side: BorderSide(color: AppColors.white.withValues(alpha: 0.1)),
        ),
        clipBehavior: Clip.hardEdge,
        backgroundColor: AppColors.green,
        content: Row(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            if (leading != null) leading,
            hSpace8,
            Expanded(
              child: Text(
                content,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: Theme.of(Get.context!)
                    .textTheme
                    .labelLarge
                    ?.copyWith(color: AppColors.white.withValues(alpha: 0.8)),
              ),
            ),
          ],
        ),
        action: actionText != null
            ? SnackBarAction(
                label: 'Login',
                onPressed: onActionPressed!,
                textColor: AppColors.orange,
              )
            : null,
      ),
    );
  }
}
