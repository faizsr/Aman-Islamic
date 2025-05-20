import 'package:aman_mobile/src/core/common/iman_point_tile.dart';
import 'package:aman_mobile/src/core/common/k_icon_button.dart';
import 'package:aman_mobile/src/core/router/app_router_constants.dart';
import 'package:aman_mobile/src/core/styles/app_textstyles.dart';
import 'package:aman_mobile/src/core/utils/constants/app_constants.dart';
import 'package:aman_mobile/src/core/utils/constants/app_icons.dart';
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
      backgroundColor: Theme.of(context).primaryColor,
      title: Text(
        'Quran',
        style: AppTextstyles.subTitleLg.copyWith(
          color: Theme.of(context).colorScheme.onPrimary,
        ),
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
        hSpace8,
        KIconButton(
          onPressed: () => Get.toNamed(AppRouterConstants.quranSearch),
          icon: AppIcons.search,
          color: Theme.of(context).textTheme.labelLarge?.color,
        ),
        hSpace8,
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
                ?.copyWith(
                    color: Theme.of(context)
                        .textTheme
                        .bodyLarge!
                        .color!
                        .withValues(alpha: 0.6)),
            indicatorColor: Theme.of(context).indicatorColor,
            indicatorSize: TabBarIndicatorSize.tab,
            dividerColor: Theme.of(context).colorScheme.outline,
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
