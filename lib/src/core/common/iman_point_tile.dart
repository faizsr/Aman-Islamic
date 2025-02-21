import 'package:aman_mobile/src/core/router/app_router_constants.dart';
import 'package:aman_mobile/src/core/styles/app_colors.dart';
import 'package:aman_mobile/src/core/utils/constants/app_assets.dart';
import 'package:aman_mobile/src/core/utils/constants/app_constants.dart';
import 'package:aman_mobile/src/core/utils/constants/app_icons.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconify_flutter/iconify_flutter.dart';

class ImanPointCard extends StatelessWidget {
  const ImanPointCard({
    super.key,
    this.value = 0,
    this.isLoggedIn = false,
    this.decoration = false,
    this.showClickArrow = false,
  });

  final double value;
  final bool isLoggedIn;
  final bool decoration;
  final bool showClickArrow;

  @override
  Widget build(BuildContext context) {
    if (isLoggedIn) {
      return Container(
        padding: decoration ? const EdgeInsets.fromLTRB(10, 4, 10, 4) : null,
        decoration: decoration
            ? BoxDecoration(
                borderRadius: BorderRadius.circular(6),
                gradient: LinearGradient(
                  colors: [
                    AppColors.black,
                    AppColors.green,
                  ],
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                ),
              )
            : null,
        child: Row(
          children: [
            Image.asset(
              AppAssets.pointCoin,
              width: 16,
            ),
            hSpace8,
            Text(
              '$value',
              style: Theme.of(context)
                  .textTheme
                  .labelLarge
                  ?.copyWith(color: AppColors.white, fontFamily: lexendDeca),
            ),
            if (showClickArrow) Iconify(AppIcons.arrowRightIos),
          ],
        ),
      );
    }
    // If not logged in show earn card and navigate to login page
    return GestureDetector(
      onTap: () {
        if (!isLoggedIn) {
          Get.toNamed(AppRouterConstants.signInEmail);
        }
      },
      child: Container(
        padding: EdgeInsets.fromLTRB(10, 4, 10, 4),
        decoration: BoxDecoration(
          color: AppColors.darkGreen,
          borderRadius: BorderRadius.circular(6),
        ),
        child: Row(
          children: [
            Image.asset(
              AppAssets.pointCoin,
              width: 14,
            ),
            hSpace8,
            Text(
              'Earn',
              style: Theme.of(context)
                  .textTheme
                  .bodyMedium
                  ?.copyWith(color: AppColors.white, fontFamily: lexendDeca),
            )
          ],
        ),
      ),
    );
  }
}

  //  Container(
          // padding: const EdgeInsets.fromLTRB(8, 4, 8, 4),
          // decoration: BoxDecoration(
          //   borderRadius: BorderRadius.circular(8),
          //   gradient: LinearGradient(
          //     colors: [
          //       AppColors.black,
          //       AppColors.green,
          //     ],
          //     begin: Alignment.topCenter,
          //     end: Alignment.bottomCenter,
          //   ),
          // ),
  //         child: Row(
  //           children: [
  //             Image.asset(
  //               AppAssets.pointCoin,
  //               width: 16,
  //             ),
  //             hSpace8,
  //             Text(
  //               '0.00',
  //               style: Theme.of(context)
  //                   .textTheme
  //                   .labelLarge
  //                   ?.copyWith(color: AppColors.white),
  //             ),
  //           ],
  //         ),
  //       ),