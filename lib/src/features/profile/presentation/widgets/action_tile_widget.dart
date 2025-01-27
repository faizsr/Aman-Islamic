import 'package:aman_mobile/src/core/styles/app_colors.dart';
import 'package:aman_mobile/src/core/utils/constants/app_constants.dart';
import 'package:aman_mobile/src/core/utils/constants/app_icons.dart';
import 'package:flutter/material.dart';
import 'package:iconify_flutter/iconify_flutter.dart';

class ActionTileWidget extends StatelessWidget {
  final String leading;
  final String title;
  final Color? titleClr;
  final bool titleBold;
  final double iconSize;
  final double hPadding;
  final bool enableBg;
  final double vPadding;
  final bool tBorder;
  final bool bBorder;
  final void Function()? onTap;
  final String trailingText;

  const ActionTileWidget({
    super.key,
    required this.title,
    this.titleClr,
    this.titleBold = false,
    this.leading = '',
    this.iconSize = 20,
    this.hPadding = 0,
    this.vPadding = 16,
    this.enableBg = false,
    this.tBorder = false,
    this.bBorder = false,
    this.onTap,
    this.trailingText = '',
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.fromLTRB(hPadding, vPadding, hPadding, vPadding),
        decoration: enableBg
            ? BoxDecoration(
                gradient: LinearGradient(
                  colors: [AppColors.lightGreen, AppColors.green],
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                ),
                borderRadius: BorderRadius.circular(10),
              )
            : BoxDecoration(
                border: Border(
                  top: tBorder
                      ? BorderSide(
                          color: AppColors.black.withValues(alpha: 0.15),
                        )
                      : BorderSide(color: AppColors.transparent),
                  bottom: bBorder
                      ? BorderSide(
                          color: AppColors.black.withValues(alpha: 0.15),
                        )
                      : BorderSide(color: AppColors.transparent),
                ),
              ),
        child: Row(
          children: [
            if (leading.isNotEmpty) ...[
              SizedBox(
                width: 20,
                child: Iconify(
                  leading,
                  size: iconSize,
                  color: AppColors.darkGreen,
                ),
              ),
              hSpace12,
            ],
            Text(
              title,
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: titleClr ?? AppColors.white,
                    fontFamily: sfPro,
                    fontWeight: titleBold ? FontWeight.w500 : null,
                  ),
            ),
            const Spacer(),
            if (trailingText.isEmpty)
              Iconify(
                AppIcons.arrowRightIos,
                color: AppColors.darkGreen,
              ),
            if (trailingText.isNotEmpty)
              Text(
                trailingText,
                style: Theme.of(context)
                    .textTheme
                    .bodyMedium
                    ?.copyWith(fontFamily: sfPro),
              ),
          ],
        ),
      ),
    );
  }
}
