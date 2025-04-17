import 'package:aman_mobile/src/core/helper/responsive_helper.dart';
import 'package:aman_mobile/src/core/router/app_router_constants.dart';
import 'package:aman_mobile/src/core/styles/app_colors.dart';
import 'package:aman_mobile/src/core/utils/constants/app_assets.dart';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:get/get.dart';

class SplashPage extends StatefulWidget {
  const SplashPage({super.key});

  @override
  State<SplashPage> createState() => _SplashPageState();
}

class _SplashPageState extends State<SplashPage> {
  @override
  void initState() {
    navigateToHome();
    super.initState();
  }

  Future<void> navigateToHome() async {
    await Future.delayed(3500.ms);
    Get.offAndToNamed(AppRouterConstants.main);
  }

  @override
  Widget build(BuildContext context) {
    double w = ResponsiveHelper.getWidth(context);

    return Scaffold(
      backgroundColor: AppColors.green,
      appBar: AppBar(
        backgroundColor: AppColors.green,
        toolbarHeight: 0,
      ),
      body: Stack(
        children: [
          Align(
            child: Transform.rotate(
              angle: 0.8,
              child: Transform.scale(
                scale: 2.4,
                child: Image.asset(
                  AppAssets.artBoard3,
                  fit: BoxFit.fitHeight,
                ),
              ),
            ),
          ).animate().rotate(
              delay: Duration(milliseconds: 800),
              duration: Duration(seconds: 20)),
          Center(
            child: SizedBox(
              width: w / 4.5,
              child: Image.asset(
                AppAssets.amanLogo,
                opacity: AlwaysStoppedAnimation(0.9),
              ),
            ),
          ).animate().fadeIn(
              delay: Duration(milliseconds: 200),
              duration: Duration(milliseconds: 600)),
          Center(
            child: Container(
              padding: EdgeInsets.only(top: 5, left: 2),
              width: w / 4.5,
              child: Image.asset(
                AppAssets.amanLogo,
                color: AppColors.lightGreen,
                opacity: AlwaysStoppedAnimation(0.9),
              ),
            ),
          ).animate().fadeIn(
              delay: Duration(milliseconds: 300),
              duration: Duration(milliseconds: 600)),
        ],
      ),
    );
  }
}
