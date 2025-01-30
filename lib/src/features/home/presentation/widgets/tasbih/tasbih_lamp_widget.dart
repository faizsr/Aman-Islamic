import 'package:aman_mobile/src/core/helper/responsive_helper.dart';
import 'package:aman_mobile/src/core/utils/constants/app_assets.dart';
import 'package:flutter/material.dart';

class TasbihLampWidget extends StatelessWidget {
  const TasbihLampWidget({super.key});

  @override
  Widget build(BuildContext context) {
    double h = ResponsiveHelper.getHeight(context);

    return SizedBox(
      height: h / 3.2,
      child: Stack(
        children: [
          Positioned(
            left: 0,
            child: Image.asset(
              AppAssets.lightLamp,
              width: h * 0.12,
            ),
          ),
          Positioned(
            top: -80,
            left: 0,
            right: 0,
            child: Center(
              child: Image.asset(
                AppAssets.lightLamp,
                alignment: Alignment.center,
                width: h * 0.1,
              ),
            ),
          ),
          Positioned(
            right: 0,
            top: -20,
            child: Image.asset(
              AppAssets.lightLamp,
              width: h * 0.12,
            ),
          ),
        ],
      ),
    );
  }
}
