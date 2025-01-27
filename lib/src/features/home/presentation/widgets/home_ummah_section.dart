import 'dart:ui';

import 'package:aman_mobile/src/core/helper/responsive_helper.dart';
import 'package:aman_mobile/src/core/styles/app_colors.dart';
import 'package:aman_mobile/src/core/styles/app_textstyles.dart';
import 'package:aman_mobile/src/core/utils/constants/app_constants.dart';
import 'package:aman_mobile/src/core/utils/constants/app_icons.dart';
import 'package:aman_mobile/src/features/home/presentation/utils/prayer_dummy_data.dart';
import 'package:flutter/material.dart';
import 'package:iconify_flutter/iconify_flutter.dart';

class HomeUmmahSection extends StatelessWidget {
  const HomeUmmahSection({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    double w = ResponsiveHelper.getWidth(context);

    return Column(
      children: [
        buildSubTitle(context),
        vSpace2,
        SizedBox(
          width: w,
          child: Wrap(
            spacing: 10,
            runSpacing: 10,
            children: List.generate(
              4,
              (index) {
                return buildUmmahCard(w, index, context);
              },
            ),
          ),
        )
      ],
    );
  }

  ClipRRect buildUmmahCard(double w, int index, BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(10),
      child: SizedBox(
        width: (w / 2) - 19,
        child: AspectRatio(
          aspectRatio: 3 / 4,
          child: Stack(
            children: [
              Positioned.fill(
                child: Image.asset(
                  ummahImageList[index],
                  fit: BoxFit.cover,
                ),
              ),
              Positioned(
                bottom: 0,
                child: ClipRRect(
                  child: BackdropFilter(
                    filter: ImageFilter.blur(sigmaX: 14, sigmaY: 14),
                    child: Container(
                      padding: const EdgeInsets.fromLTRB(8, 6, 8, 6),
                      width: (w / 2) - 17,
                      color: AppColors.black.withValues(alpha: 0.3),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Lorem Ipsum dolor sit amet, consectetuer.',
                            style: Theme.of(context)
                                .textTheme
                                .bodySmall
                                ?.copyWith(
                                    fontWeight: FontWeight.w600,
                                    color: AppColors.white),
                          ),
                          Row(
                            children: [
                              Text(
                                'Lorem Ipsum dolor sit amet.',
                                style: AppTextstyles.extraSmall.copyWith(
                                  color: AppColors.white.withValues(alpha: 0.5),
                                ),
                              ),
                              const Spacer(),
                              Iconify(
                                AppIcons.thumbLike,
                                size: 8,
                              ),
                              hSpace4,
                              Text(
                                '10',
                                style: AppTextstyles.extraSmall.copyWith(
                                  fontWeight: FontWeight.w600,
                                  color: AppColors.white.withValues(alpha: 0.8),
                                ),
                              )
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }

  Row buildSubTitle(BuildContext context) {
    return Row(
      children: [
        Text(
          'Ummah',
          style: AppTextstyles.subTitleLg,
        ),
        const Spacer(),
        Text(
          'More',
          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                color: AppColors.green,
                fontWeight: FontWeight.w600,
                decoration: TextDecoration.underline,
                decorationColor: AppColors.green,
              ),
        )
      ],
    );
  }
}
