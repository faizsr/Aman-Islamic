import 'package:aman_mobile/src/core/styles/app_colors.dart';
import 'package:aman_mobile/src/core/utils/constants/app_icons.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconify_flutter/iconify_flutter.dart';

class KBackButton extends StatelessWidget {
  const KBackButton({super.key, this.border = true, this.padding});

  final bool border;
  final double? padding;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: EdgeInsets.only(top: 8, left: padding ?? 20),
        child: IconButton(
          onPressed: () => Get.back(),
          icon: Iconify(AppIcons.arrowLeft, size: 12, color: AppColors.white),
          style: IconButton.styleFrom(
            shape: border
                ? CircleBorder(
                    side: BorderSide(color: AppColors.white, width: 0.5),
                  )
                : null,
          ),
        ),
      ),
    );
  }
}
