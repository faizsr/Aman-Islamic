import 'package:aman_mobile/src/core/styles/app_colors.dart';
import 'package:aman_mobile/src/core/styles/app_textstyles.dart';
import 'package:flutter/material.dart';

class PrayerPageAppbar extends StatelessWidget implements PreferredSizeWidget {
  const PrayerPageAppbar({
    super.key,
    this.tabController,
    this.height = kToolbarHeight,
  });

  final double height;
  final TabController? tabController;

  @override
  Size get preferredSize => Size.fromHeight(height + 40);

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: Colors.white,
      title: Text(
        'Prayer',
        style: AppTextstyles.subTitleLg,
      ),
      // actions: [
      //   IconButton(
      //     onPressed: () {},
      //     icon: Iconify(AppIcons.notification, size: 22),
      //   ),
      // ],
      bottom: PreferredSize(
        preferredSize: const Size.fromHeight(40),
        child: Align(
          alignment: Alignment.centerLeft,
          child: TabBar(
            controller: tabController,
            padding: const EdgeInsets.all(0),
            indicatorPadding: EdgeInsets.zero,
            labelPadding: const EdgeInsets.fromLTRB(16, 0, 16, 0),
            dividerHeight: 0,
            isScrollable: true,
            indicatorWeight: 1,
            labelStyle: Theme.of(context).textTheme.bodyMedium,
            unselectedLabelStyle: Theme.of(context)
                .textTheme
                .bodyMedium
                ?.copyWith(color: AppColors.darkGreen.withValues(alpha: 0.6)),
            indicatorColor: AppColors.darkGreen,
            indicatorSize: TabBarIndicatorSize.label,
            tabAlignment: TabAlignment.start,
            tabs: const [
              Tab(text: 'Salah'),
              Tab(text: 'Hajj & Umrah'),
            ],
          ),
        ),
      ),
    );
  }
}
