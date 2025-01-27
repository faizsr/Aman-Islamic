import 'package:aman_mobile/src/core/styles/app_colors.dart';
import 'package:aman_mobile/src/core/styles/app_textstyles.dart';
import 'package:aman_mobile/src/core/utils/constants/app_assets.dart';
import 'package:aman_mobile/src/core/utils/constants/app_constants.dart';
import 'package:aman_mobile/src/core/utils/constants/app_icons.dart';
import 'package:flutter/material.dart';
import 'package:iconify_flutter/iconify_flutter.dart';

class QuranPageAppbar extends StatelessWidget implements PreferredSizeWidget {
  const QuranPageAppbar({super.key});

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight + 40);

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: Colors.white,
      title: Text(
        'Quran',
        style: AppTextstyles.subTitleLg,
      ),
      actions: [
        Container(
          padding: const EdgeInsets.fromLTRB(8, 4, 8, 4),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(8),
            gradient: LinearGradient(
              colors: [
                AppColors.black,
                AppColors.green,
              ],
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
            ),
          ),
          child: Row(
            children: [
              Image.asset(
                AppAssets.pointCoin,
                width: 16,
              ),
              hSpace8,
              Text(
                '0.00',
                style: Theme.of(context)
                    .textTheme
                    .labelLarge
                    ?.copyWith(color: AppColors.white),
              ),
            ],
          ),
        ),
        IconButton(
          onPressed: () {},
          icon: Iconify(
            AppIcons.settings,
            size: 22,
            color: AppColors.darkGreen,
          ),
        ),
      ],
      bottom: PreferredSize(
        preferredSize: const Size.fromHeight(40),
        child: Align(
          alignment: Alignment.centerLeft,
          child: TabBar(
            padding: const EdgeInsets.all(0),
            indicatorPadding: EdgeInsets.zero,
            labelPadding: const EdgeInsets.fromLTRB(16, 0, 16, 0),
            indicatorWeight: 1,
            labelStyle: Theme.of(context).textTheme.bodyMedium,
            unselectedLabelStyle: Theme.of(context)
                .textTheme
                .bodyMedium
                ?.copyWith(color: AppColors.darkGreen.withValues(alpha: 0.6)),
            indicatorColor: AppColors.darkGreen,
            indicatorSize: TabBarIndicatorSize.tab,
            tabs: const [
              Tab(text: 'Surah'),
              Tab(text: 'Juz'),
            ],
          ),
        ),
      ),
    );
  }
}
