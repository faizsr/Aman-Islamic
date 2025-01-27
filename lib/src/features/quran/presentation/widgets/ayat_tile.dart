import 'package:aman_mobile/src/core/common/k_icon_button.dart';
import 'package:aman_mobile/src/core/helper/responsive_helper.dart';
import 'package:aman_mobile/src/core/styles/app_colors.dart';
import 'package:aman_mobile/src/core/utils/constants/app_assets.dart';
import 'package:aman_mobile/src/core/utils/constants/app_constants.dart';
import 'package:aman_mobile/src/core/utils/constants/app_icons.dart';
import 'package:flutter/material.dart';

class AyatTile extends StatelessWidget {
  const AyatTile({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    double w = ResponsiveHelper.getWidth(context);

    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  Image.asset(
                    AppAssets.quranNumCount,
                    color: AppColors.darkGreen,
                    width: 24,
                  ),
                  hSpace8,
                  const Text(
                    'بِسْمِ ٱللَّهِ ٱلرَّحْمَـٰنِ ٱلرَّحِيمِ',
                    style: TextStyle(fontSize: 20),
                  ),
                ],
              ),
              vSpace12,
              Align(
                alignment: Alignment.centerLeft,
                child: SizedBox(
                  width: w / 1.2,
                  child: Text(
                    'In the Name of Allah—the Most Compassionate, Most Merciful.',
                    style: Theme.of(context).textTheme.bodyLarge,
                  ),
                ),
              ),
            ],
          ),
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(4, 4, 4, 4),
          child: Row(
            children: [
              KIconButton(
                icon: AppIcons.play,
                color: AppColors.black,
                iconSize: 22,
              ),
              const Spacer(),
              KIconButton(icon: AppIcons.addFavorite),
              KIconButton(icon: AppIcons.repeat),
              KIconButton(icon: AppIcons.more2),
            ],
          ),
        )
      ],
    );
  }
}
