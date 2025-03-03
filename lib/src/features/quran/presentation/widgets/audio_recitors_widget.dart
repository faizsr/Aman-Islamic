import 'package:aman_mobile/src/core/common/k_icon_button.dart';
import 'package:aman_mobile/src/core/helper/responsive_helper.dart';
import 'package:aman_mobile/src/core/styles/app_colors.dart';
import 'package:aman_mobile/src/core/styles/app_textstyles.dart';
import 'package:aman_mobile/src/core/utils/constants/app_assets.dart';
import 'package:aman_mobile/src/core/utils/constants/app_constants.dart';
import 'package:aman_mobile/src/core/utils/constants/app_icons.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:get/get.dart';

class AudioRecitorsWidget extends StatelessWidget {
  const AudioRecitorsWidget({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final recitorImgList = [
      AppAssets.adbulRahmanAlSudais,
      AppAssets.abdullahBasfar,
      AppAssets.abuBakrAshShaatri,
      AppAssets.alafasy,
      AppAssets.muhammadJibreel,
    ];
    final recitorNameList = [
      'Adbul Rahman Al Sudais',
      'Adbullah Basfar',
      'Abu Bakr Ash Shaatri',
      'Alafasy',
      'Muhammad Jibreel',
    ];
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 4, 8, 4),
          child: Row(
            children: [
              Text(
                'Audio',
                style: AppTextstyles.subTitleLg.copyWith(
                  color: AppColors.black,
                ),
              ),
              const Spacer(),
              KIconButton(
                icon: AppIcons.close,
                iconSize: 30,
                color: AppColors.black,
                onPressed: () => Get.back(),
              )
            ],
          ),
        ),
        separator2,
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
          child: Text(
            'Recitors',
            style: AppTextstyles.subTitlemd.copyWith(
              color: AppColors.black,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          padding: const EdgeInsets.fromLTRB(16, 0, 16, 20),
          child: Row(
            spacing: 16,
            children: List.generate(
              5,
              (index) => buildRecitorCard(
                context,
                recitorImgList[index],
                recitorNameList[index],
                index,
              ),
            ),
          ),
        )
      ],
    );
  }

  Widget buildRecitorCard(
    BuildContext context,
    String img,
    String name,
    int index,
  ) {
    double w = ResponsiveHelper.getWidth(context);

    return GestureDetector(
      onTap: () {
        if (index != 0) {
          Fluttertoast.showToast(
            msg: 'Switching recitors feature coming soon!!',
            backgroundColor: AppColors.darkGreen.withValues(alpha: 0.8),
          );
        }
      },
      child: Column(
        children: [
          Container(
            height: 140,
            width: w / 3,
            decoration: BoxDecoration(
              color: AppColors.green.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(10),
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(10),
              child: Image.asset(
                img,
                fit: BoxFit.cover,
              ),
            ),
          ),
          vSpace8,
          Container(
            padding: const EdgeInsets.all(4),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(8),
            ),
            width: w / 3,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  name,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(),
                ),
                vSpace4,
                Text(
                  'Arabic',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: AppColors.black.withValues(alpha: 0.6),
                      ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
