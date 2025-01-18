import 'package:aman_mobile/src/core/styles/app_colors.dart';
import 'package:aman_mobile/src/core/utils/constants/app_constants.dart';
import 'package:aman_mobile/src/core/utils/constants/app_icons.dart';
import 'package:flutter/material.dart';
import 'package:iconify_flutter/iconify_flutter.dart';

class ActionTileWidget extends StatelessWidget {
  final String leading;
  final String title;
  final double iconSize;
  final double hPadding;
  final bool enableBg;
  final double vPadding;
  final void Function()? onTap;

  const ActionTileWidget({
    super.key,
    required this.leading,
    required this.title,
    this.iconSize = 20,
    this.hPadding = 0,
    this.vPadding = 16,
    this.enableBg = false,
    this.onTap,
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
            : null,
        child: Row(
          children: [
            SizedBox(
              width: 20,
              child: Iconify(
                leading,
                size: iconSize,
                color: AppColors.darkGreen,
              ),
            ),
            hSpace12,
            Text(
              title,
              style: Theme.of(context)
                  .textTheme
                  .bodyMedium
                  ?.copyWith(color: AppColors.white, fontFamily: sfPro),
            ),
            const Spacer(),
            Iconify(
              AppIcons.arrowRightIos,
              color: AppColors.darkGreen,
            ),
          ],
        ),
      ),
    );
  }
}
