import 'package:aman_mobile/src/core/common/k_text_button.dart';
import 'package:aman_mobile/src/core/helper/responsive_helper.dart';
import 'package:aman_mobile/src/core/router/app_router_constants.dart';
import 'package:aman_mobile/src/core/styles/app_colors.dart';
import 'package:aman_mobile/src/core/styles/app_textstyles.dart';
import 'package:aman_mobile/src/core/utils/constants/app_assets.dart';
import 'package:aman_mobile/src/core/utils/constants/app_constants.dart';
import 'package:aman_mobile/src/features/home/data/models/home_models.dart';
import 'package:get/get.dart';
import 'package:iconify_flutter/iconify_flutter.dart';
import 'package:flutter/material.dart';

class HomeEarnImanPoints extends StatelessWidget {
  final double lPadding;
  final TextStyle? subTitleStyle;
  final Color? cardBg;

  const HomeEarnImanPoints({
    super.key,
    this.lPadding = 16,
    this.subTitleStyle,
    this.cardBg,
  });

  @override
  Widget build(BuildContext context) {
    double w = ResponsiveHelper.getWidth(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: EdgeInsets.fromLTRB(lPadding, 0, 0, 0),
          child: Text(
            subTitleStyle != null
                ? 'How to Earn Iman Points?'
                : 'Earn Iman Points',
            style: subTitleStyle ??
                AppTextstyles.subTitlemd.copyWith(
                  color: Theme.of(context).colorScheme.onPrimary,
                  height: 1,
                ),
          ),
        ),
        vSpace8,
        SingleChildScrollView(
          padding: EdgeInsets.fromLTRB(lPadding, 0, 16, 0),
          scrollDirection: Axis.horizontal,
          physics: const BouncingScrollPhysics(),
          child: Wrap(
            spacing: 8,
            children: List.generate(
              5,
              (index) {
                var imanPointModel = imanPointDummyData[index];
                return buildCard(w, imanPointModel, context);
              },
            ),
          ),
        )
      ],
    );
  }

  Container buildCard(
    double w,
    ImanTestPointModel imanPointModel,
    BuildContext context,
  ) {
    return Container(
      width: w / 3.4,
      decoration: BoxDecoration(
        color: cardBg ?? AppColors.green,
        borderRadius: BorderRadius.circular(5),
      ),
      child: Stack(
        children: [
          Positioned(
            right: -90,
            left: 10,
            child: Transform.scale(
              scale: 1.2,
              child: Transform.rotate(
                angle: 2.0,
                child: Opacity(
                  opacity: 0.5,
                  child: Image.asset(
                    AppAssets.artBoard,
                    fit: BoxFit.cover,
                  ),
                ),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(12),
            child: Column(
              children: [
                vSpace4,
                Iconify(imanPointModel.icon),
                vSpace12,
                Text(
                  imanPointModel.title,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  textAlign: TextAlign.center,
                  style: Theme.of(context)
                      .textTheme
                      .bodySmall
                      ?.copyWith(color: AppColors.white),
                ),
                vSpace12,
                SizedBox(
                  width: w,
                  child: KTextButton(
                    label: 'Know More',
                    labelSmall: true,
                    bgColor: AppColors.lightGreen,
                    borderRadius: 4,
                    onPressed: () {
                      Get.toNamed(AppRouterConstants.dailyChecklist);
                    },
                  ),
                )
              ],
            ),
          ),
        ],
      ),
    );
  }
}
