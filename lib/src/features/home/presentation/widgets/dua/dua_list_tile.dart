import 'package:aman_mobile/src/core/router/app_router_constants.dart';
import 'package:aman_mobile/src/core/styles/app_colors.dart';
import 'package:aman_mobile/src/core/styles/app_textstyles.dart';
import 'package:aman_mobile/src/core/utils/constants/app_assets.dart';
import 'package:aman_mobile/src/core/utils/constants/app_constants.dart';
import 'package:aman_mobile/src/core/utils/constants/app_icons.dart';
import 'package:aman_mobile/src/features/home/data/models/dua_model.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconify_flutter/iconify_flutter.dart';

class DuaListTile extends StatelessWidget {
  const DuaListTile({super.key, required this.index});

  final int index;

  @override
  Widget build(BuildContext context) {
    List<String> duaTitles = [
      'Daily Duas',
      'Essential Duas',
      'Dhikr After Salah',
      'Morning Dhikr',
      'Evening Dhikr',
    ];
    List<DuaType> duaEnums = [
      DuaType.dailyDua,
      DuaType.essentialDua,
      DuaType.dikrAfterSalah,
      DuaType.morningDikr,
      DuaType.eveningDikr,
    ];
    List<int> duasLength = [38, 8, 13, 19, 19];

    return GestureDetector(
      onTap: () {
        Get.toNamed(
          AppRouterConstants.duaView,
          arguments: {'title': duaTitles[index], 'type': duaEnums[index]},
        );
      },
      child: Stack(
        children: [
          Container(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 12),
            decoration: BoxDecoration(
              color: index == 1 || index == 2 || index == 4
                  ? AppColors.lightGreen
                  : AppColors.teal.withValues(alpha: 0.6),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Stack(
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      duaTitles[index],
                      style: AppTextstyles.subTitlemd.copyWith(
                        fontFamily: sfPro,
                      ),
                    ),
                    const Spacer(),
                    Text(
                      '${duasLength[index]} chapters',
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: AppColors.black.withValues(alpha: 0.6),
                        fontFamily: sfPro,
                      ),
                    ),
                  ],
                ),
                Align(
                  alignment: Alignment.bottomRight,
                  child: Container(
                    padding: const EdgeInsets.all(2),
                    decoration: BoxDecoration(
                      color: AppColors.white.withValues(alpha: 0.5),
                      shape: BoxShape.circle,
                    ),
                    child: Iconify(
                      AppIcons.arrowRightIos,
                      color: AppColors.black,
                    ),
                  ),
                ),
              ],
            ),
          ),
          Positioned(
            left: 80,
            right: -120,
            top: -120,
            child: Image.asset(AppAssets.artBoard),
          ),
        ],
      ),
    );
  }
}
