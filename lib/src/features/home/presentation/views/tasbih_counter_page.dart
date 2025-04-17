import 'package:aman_mobile/src/core/common/custom_appbar.dart';
import 'package:aman_mobile/src/core/common/k_icon_button.dart';
import 'package:aman_mobile/src/core/helper/responsive_helper.dart';
import 'package:aman_mobile/src/core/styles/app_colors.dart';
import 'package:aman_mobile/src/core/utils/constants/app_assets.dart';
import 'package:aman_mobile/src/core/utils/constants/app_constants.dart';
import 'package:aman_mobile/src/core/utils/constants/app_icons.dart';
import 'package:aman_mobile/src/features/home/presentation/controllers/tasbih_controller.dart';
import 'package:aman_mobile/src/features/home/presentation/widgets/tasbih/tasbih_counter_widget.dart';
import 'package:aman_mobile/src/features/home/presentation/widgets/tasbih/tasbih_lamp_widget.dart';
import 'package:aman_mobile/src/features/home/presentation/widgets/tasbih/tasbih_settings_bottom_sheet.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class TasbihCounterPage extends StatelessWidget {
  const TasbihCounterPage({super.key});

  @override
  Widget build(BuildContext context) {
    final tasbihCtlr = Get.find<TasbihController>();
    double h = ResponsiveHelper.getHeight(context);

    return Scaffold(
      body: Stack(
        children: [
          buildBackground(),
          if (!Get.isDarkMode) buildBgMosque(h),
          SafeArea(
            child: Column(
              children: [
                buildAppbar(context, tasbihCtlr),
                const TasbihLampWidget(),
                vSpace40,
                const Spacer(),
                const TasbihCounterWidget(),
                const Spacer(),
              ],
            ),
          ),
        ],
      ),
    );
  }

  SizedBox buildAppbar(BuildContext context, TasbihController tasbihCtlr) {
    return SizedBox(
      height: kToolbarHeight,
      child: CustomAppbar(
        title: 'Tasbih',
        bgColor: AppColors.transparent,
        actions: [
          KIconButton(
            icon: AppIcons.edit,
            iconSize: 22,
            color: Theme.of(context).textTheme.labelLarge!.color,
            onPressed: () {
              showModalBottomSheet(
                context: context,
                isScrollControlled: true,
                shape: const RoundedRectangleBorder(),
                backgroundColor: Theme.of(context).primaryColor,
                builder: (context) => const TasbihSettingBottomSheet(),
              ).then((value) {
                // Reseting back to selected limit
                tasbihCtlr.tempLimit.value = tasbihCtlr.limit.value;
              });
            },
          ),
          hSpace4
        ],
      ),
    );
  }

  Positioned buildBgMosque(double h) {
    return Positioned(
      height: h / 0.9,
      left: 0,
      right: 0,
      child: Opacity(
        opacity: 0.6,
        child: Image.asset(AppAssets.mosque2),
      ),
    );
  }

  Positioned buildBackground() {
    return Positioned(
      top: 30,
      left: 0,
      right: 0,
      child: Opacity(
        opacity: Get.isDarkMode ? 0.6 : 0.3,
        child: Transform.scale(
          scale: 2.2,
          child: Image.asset(AppAssets.artBoard2),
        ),
      ),
    );
  }
}
