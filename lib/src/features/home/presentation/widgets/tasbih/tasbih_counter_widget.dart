import 'package:aman_mobile/src/core/common/k_icon_button.dart';
import 'package:aman_mobile/src/core/helper/responsive_helper.dart';
import 'package:aman_mobile/src/core/styles/app_colors.dart';
import 'package:aman_mobile/src/core/styles/app_textstyles.dart';
import 'package:aman_mobile/src/core/utils/constants/app_assets.dart';
import 'package:aman_mobile/src/core/utils/constants/app_constants.dart';
import 'package:aman_mobile/src/core/utils/constants/app_icons.dart';
import 'package:aman_mobile/src/features/auth/presentation/controllers/auth_controller.dart';
import 'package:aman_mobile/src/features/home/presentation/controllers/tasbih_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class TasbihCounterWidget extends StatefulWidget {
  const TasbihCounterWidget({super.key});

  @override
  State<TasbihCounterWidget> createState() => _TasbihCounterWidgetState();
}

class _TasbihCounterWidgetState extends State<TasbihCounterWidget> {
  final tasbihCtlr = Get.find<TasbihController>();
  final authCtlr = Get.find<AuthController>();

  @override
  Widget build(BuildContext context) {
    double w = ResponsiveHelper.getWidth(context);

    return Obx(() {
      return GestureDetector(
        onTap: () => tasbihCtlr.increment(authCtlr.loggedInStatus.value),
        child: Stack(
          children: [
            Column(
              children: [
                SizedBox(
                  width: w / 2,
                  child: Stack(
                    alignment: Alignment.center,
                    children: [
                      Container(
                        width: w / 3.3,
                        height: w / 3.3,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          gradient: RadialGradient(
                            colors: [
                              AppColors.lightGreen,
                              AppColors.darkGreen,
                            ],
                          ),
                        ),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            buildCountText(context),
                            vSpace2,
                            buildCountRoundText(context)
                          ],
                        ),
                      ),
                      Image.asset(AppAssets.tasbihBorder),
                    ],
                  ),
                ),
                Transform.scale(
                  scale: 1.1,
                  child: Image.asset(
                    Get.isDarkMode
                        ? AppAssets.tasbihCounterBaseDark
                        : AppAssets.tasbihCounterBase,
                  ),
                ),
              ],
            ),
            Positioned(
              bottom: 45,
              right: 90,
              child: KIconButton(
                icon: AppIcons.restart,
                iconSize: 20,
                color: Theme.of(context).textTheme.labelLarge!.color,
                onPressed: () => tasbihCtlr.reset(),
              ),
            ),
          ],
        ),
      );
    });
  }

  Text buildCountRoundText(BuildContext context) {
    return Text(
      'Round ${tasbihCtlr.round}',
      style: Theme.of(context)
          .textTheme
          .bodyMedium
          ?.copyWith(color: AppColors.white.withValues(alpha: 0.8)),
    );
  }

  Row buildCountText(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        Text(
          '${tasbihCtlr.count}',
          style: AppTextstyles.subTitleLg
              .copyWith(color: AppColors.white, height: 1),
        ),
        Text(
          ' / ${tasbihCtlr.limit}',
          style: Theme.of(context)
              .textTheme
              .labelLarge
              ?.copyWith(color: AppColors.white, height: 0),
        ),
      ],
    );
  }
}
