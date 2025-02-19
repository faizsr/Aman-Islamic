import 'dart:math';

import 'package:aman_mobile/src/core/common/custom_appbar.dart';
import 'package:aman_mobile/src/core/common/k_text_button.dart';
import 'package:aman_mobile/src/core/helper/responsive_helper.dart';
import 'package:aman_mobile/src/core/styles/app_colors.dart';
import 'package:aman_mobile/src/core/utils/constants/app_assets.dart';
import 'package:aman_mobile/src/core/utils/constants/app_constants.dart';
import 'package:aman_mobile/src/core/utils/constants/app_icons.dart';
import 'package:aman_mobile/src/features/home/presentation/controllers/home_controller.dart';
import 'package:aman_mobile/src/features/home/presentation/controllers/qibla_controller.dart';
import 'package:aman_mobile/src/features/home/presentation/widgets/qibla/compass_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_compass/flutter_compass.dart';
import 'package:get/get.dart';
import 'package:iconify_flutter/iconify_flutter.dart';

class QiblaPage extends StatefulWidget {
  const QiblaPage({super.key});

  @override
  State<QiblaPage> createState() => _QiblaPageState();
}

class _QiblaPageState extends State<QiblaPage>
    with SingleTickerProviderStateMixin {
  final homeCtlr = Get.find<HomeController>();
  final qiblaCtlr = Get.find<QiblaController>();

  @override
  void initState() {
    final location = homeCtlr.location.value;
    if (location != null) {
      qiblaCtlr.getQiblaDirection(location.longitude, location.latitude);
    }
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppbar(
        title: 'Qibla',
        centerTitle: true,
        bgColor: AppColors.white,
      ),
      body: Stack(
        children: [
          buildBackground(),
          buildLocationTile(),
          StreamBuilder(
            stream: FlutterCompass.events,
            builder: (context, snapshot) {
              final direction = snapshot.data?.heading ?? 0;
              final qiblaAngle = qiblaCtlr.getQiblaAngle(direction);
              final text = qiblaCtlr.getDirectionText(qiblaAngle);
              final isMecca = qiblaAngle.abs() <= 5;

              return Center(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Iconify(
                      AppIcons.arrowDown,
                      color: AppColors.green,
                      size: 35,
                    ),
                    vSpace12,
                    SizedBox(
                      width: 320,
                      height: 320,
                      child: Stack(
                        alignment: Alignment.center,
                        clipBehavior: Clip.none,
                        children: [
                          Align(
                            child: Transform.rotate(
                              angle: (direction * (pi / 180) * -1),
                              child: CompassWidget(isMecca: isMecca),
                            ),
                          ),
                          Transform.rotate(
                            angle: (-qiblaAngle * (pi / 180) * -1),
                            child: buildMeccaPointer(qiblaAngle, isMecca),
                          ),
                          Transform.rotate(
                            angle: (-qiblaAngle * (pi / 180) * -1),
                            child: Transform.scale(
                              scale: 0.64,
                              child: Image.asset(AppAssets.needle),
                            ),
                          ),
                        ],
                      ),
                    ),
                    vSpace40,
                    vSpace40,
                    vSpace20,
                    Obx(() {
                      return Text(
                        qiblaCtlr.isLoading.value ? 'Please wait !!' : text,
                        style: Theme.of(context).textTheme.bodyMedium,
                      );
                    }),
                    vSpace20,
                  ],
                ),
              );
            },
          ),
        ],
      ),
    );
  }

  Transform buildMeccaPointer(double qiblaAngle, bool isMecca) {
    return Transform.translate(
      offset: const Offset(0, -150),
      child: SizedBox(
        width: 65,
        child: Transform.rotate(
          angle: (qiblaAngle * (pi / 180) * -1),
          child: Image.asset(isMecca ? AppAssets.mecca2 : AppAssets.mecca1),
        ),
      ),
    );
  }

  Positioned buildLocationTile() {
    return Positioned(
      top: 16,
      left: 12,
      child: Obx(() {
        return KTextButton(
          icon: AppIcons.location,
          iconColor: AppColors.black,
          iconSize: 18,
          label: homeCtlr.location.value?.place ?? '',
          labelWeight: FontWeight.normal,
        );
      }),
    );
  }

  Positioned buildBackground() {
    double w = ResponsiveHelper.getWidth(context);
    return Positioned(
      top: 40,
      bottom: 0,
      left: -w,
      child: IgnorePointer(
        child: Transform.rotate(
          angle: 1.57,
          child: Opacity(
            opacity: 0.3,
            child: Image.asset(
              AppAssets.artBoard2,
            ),
          ),
        ),
      ),
    );
  }
}
