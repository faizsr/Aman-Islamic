import 'dart:io';
import 'dart:ui';

import 'package:aman_mobile/src/core/helper/responsive_helper.dart';
import 'package:aman_mobile/src/core/styles/app_colors.dart';
import 'package:aman_mobile/src/core/utils/constants/app_constants.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:iconify_flutter/iconify_flutter.dart';

class KGradientButton extends StatelessWidget {
  const KGradientButton({
    super.key,
    this.onPressed,
    required this.text,
    this.style,
    this.disablePadding = false,
    this.disableBorder = false,
    this.disableGradient = true,
    this.borderRadius = 4,
    this.icon,
    this.isLoading = false,
    this.enableBlur = true,
    this.padding = 8,
  });

  final String text;
  final void Function()? onPressed;
  final TextStyle? style;
  final bool disablePadding;
  final bool disableBorder;
  final bool disableGradient;
  final double borderRadius;
  final String? icon;
  final bool isLoading;
  final bool enableBlur;
  final double padding;

  @override
  Widget build(BuildContext context) {
    double w = ResponsiveHelper.getWidth(context);
    double blur = enableBlur ? 14 : 0;
    Color grd1 = AppColors.darkGreen;

    return GestureDetector(
      onTap: onPressed,
      child: ClipRRect(
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: blur, sigmaY: blur),
          child: Container(
            decoration: BoxDecoration(
              border: disableBorder
                  ? null
                  : Border.all(color: AppColors.white.withValues(alpha: 0.1)),
              borderRadius: BorderRadius.circular(borderRadius),
              gradient: disableGradient
                  ? LinearGradient(
                      colors: [grd1, AppColors.darkGrey],
                      stops: const [0, 100],
                      begin: Alignment.centerLeft,
                      end: Alignment.centerRight,
                    )
                  : null,
            ),
            child: MaterialButton(
              elevation: 0,
              minWidth: w,
              height: disablePadding ? 0 : null,
              padding: disablePadding ? null : EdgeInsets.all(padding),
              color: AppColors.transparent,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(3),
              ),
              materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
              textColor: AppColors.white,
              onPressed: null,
              child: Row(
                textDirection: TextDirection.rtl,
                mainAxisSize: MainAxisSize.min,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  if (!isLoading) Text(text, style: style),
                  if (isLoading)
                    Platform.isAndroid
                        ? SizedBox(
                            height: 16,
                            width: 16,
                            child: CircularProgressIndicator(
                              color: AppColors.white,
                              strokeWidth: 1,
                            ),
                          )
                        : CupertinoActivityIndicator(color: AppColors.white),
                  if (icon != null) ...[
                    hSpace8,
                    Iconify(
                      icon!,
                      size: 20,
                      color: AppColors.white,
                    )
                  ]
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
