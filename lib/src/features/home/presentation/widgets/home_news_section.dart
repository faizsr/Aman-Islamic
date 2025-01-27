import 'package:aman_mobile/src/core/helper/responsive_helper.dart';
import 'package:aman_mobile/src/core/styles/app_colors.dart';
import 'package:aman_mobile/src/core/styles/app_textstyles.dart';
import 'package:aman_mobile/src/core/utils/constants/app_constants.dart';
import 'package:flutter/material.dart';

class HomeNewsSection extends StatelessWidget {
  const HomeNewsSection({super.key});

  @override
  Widget build(BuildContext context) {
    double w = ResponsiveHelper.getWidth(context);

    return ListView(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      padding: const EdgeInsets.fromLTRB(14, 0, 14, 14),
      children: [
        Text(
          'News and Updates',
          style: AppTextstyles.subTitleLg,
        ),
        vSpace4,
        buildNewsMainTile(context),
        vSpace12,
        separator3,
        vSpace12,
        buildNewsTile(w, context),
        vSpace12,
        separator3,
        vSpace12,
        buildNewsTile(w, context),
        vSpace12,
        separator3,
        vSpace12,
        buildNewsTile(w, context),
        vSpace12,
        separator3,
        vSpace12,
        buildNewsTile(w, context),
      ],
    );
  }

  Row buildNewsTile(double w, BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          height: 90,
          width: w / 3.2,
          decoration: BoxDecoration(
            color: AppColors.lightGreen.withValues(alpha: 0.2),
            borderRadius: BorderRadius.circular(10),
          ),
        ),
        hSpace8,
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Lorem Ipsum dolor sit amet consectetuer Duis tellus.',
                style: Theme.of(context)
                    .textTheme
                    .titleSmall
                    ?.copyWith(fontFamily: sfPro),
              ),
              vSpace4,
              Text(
                'Lorem Ipsum dolor sit amet, conse...',
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    fontFamily: sfPro,
                    color: AppColors.darkGreen.withValues(alpha: 0.6)),
              ),
              vSpace4,
              Align(
                alignment: Alignment.bottomRight,
                child: Text(
                  '7 hours ago',
                  style: AppTextstyles.extraSmall
                      .copyWith(color: AppColors.darkGreen, fontFamily: sfPro),
                ),
              )
            ],
          ),
        )
      ],
    );
  }

  Column buildNewsMainTile(BuildContext context) {
    return Column(
      children: [
        AspectRatio(
          aspectRatio: 16 / 8,
          child: Container(
            decoration: BoxDecoration(
              color: AppColors.lightGreen.withValues(alpha: 0.2),
              borderRadius: BorderRadius.circular(10),
            ),
          ),
        ),
        vSpace8,
        Text(
          'Lorem Ipsum dolor sit amet, consectetuer adipiscingelit. Duis tellus.',
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: Theme.of(context)
              .textTheme
              .titleMedium
              ?.copyWith(fontFamily: sfPro),
        ),
        vSpace2,
        Text(
          'Lorem Ipsum dolor sit amet, consectetuer adipiscingelit. Duis tellus. Donec ante dolor, iaculis nec, gravidaac...',
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
          style: Theme.of(context).textTheme.labelLarge?.copyWith(
                fontFamily: sfPro,
                color: AppColors.darkGreen.withValues(alpha: 0.6),
              ),
        ),
      ],
    );
  }
}
