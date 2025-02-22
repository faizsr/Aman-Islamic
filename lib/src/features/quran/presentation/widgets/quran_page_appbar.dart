import 'package:aman_mobile/src/core/common/iman_point_tile.dart';
import 'package:aman_mobile/src/core/styles/app_colors.dart';
import 'package:aman_mobile/src/core/styles/app_textstyles.dart';
import 'package:aman_mobile/src/core/utils/constants/app_constants.dart';
import 'package:aman_mobile/src/features/auth/presentation/controllers/auth_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class QuranPageAppbar extends StatelessWidget implements PreferredSizeWidget {
  const QuranPageAppbar({super.key});

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight + 40);

  @override
  Widget build(BuildContext context) {
    final authCtlr = Get.find<AuthController>();

    return AppBar(
      backgroundColor: Colors.white,
      title: Text(
        'Quran',
        style: AppTextstyles.subTitleLg,
      ),
      actions: [
        Obx(() {
          bool isLoggedIn = authCtlr.loggedInStatus.value;
          return ImanPointCard(
            value: 0,
            isLoggedIn: isLoggedIn,
            decoration: true,
          );
        }),
        hSpace12,
        // IconButton(
        //   onPressed: () {},
        //   icon: Iconify(
        //     AppIcons.settings,
        //     size: 22,
        //     color: AppColors.darkGreen,
        //   ),
        // ),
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
