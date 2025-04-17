import 'package:aman_mobile/src/core/helper/responsive_helper.dart';
import 'package:aman_mobile/src/core/styles/app_colors.dart';
import 'package:aman_mobile/src/core/utils/constants/app_icons.dart';
import 'package:aman_mobile/src/features/auth/presentation/controllers/auth_controller.dart';
import 'package:aman_mobile/src/features/profile/presentation/controllers/user_controller.dart';
import 'package:aman_mobile/src/features/profile/presentation/widgets/checklist_card.dart';
import 'package:aman_mobile/src/features/profile/presentation/widgets/daily_checklist_appbar.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class DailyChecklistPage extends StatefulWidget {
  const DailyChecklistPage({super.key});

  @override
  State<DailyChecklistPage> createState() => _DailyChecklistPageState();
}

class _DailyChecklistPageState extends State<DailyChecklistPage> {
  final userCtlr = Get.find<UserController>();
  final authCtlr = Get.find<AuthController>();

  @override
  void initState() {
    userCtlr.fetchRewards(authCtlr.loggedInStatus.value);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    double h = ResponsiveHelper.getHeight(context);

    return Scaffold(
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            pinned: true,
            leading: const SizedBox.shrink(),
            toolbarHeight: h / 3.5,
            expandedHeight: h / 2.8,
            backgroundColor: AppColors.white,
            flexibleSpace: DailyChecklistAppbar(h: h),
          ),
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
            sliver: SliverList(
              delegate: SliverChildBuilderDelegate(
                (context, index) {
                  final checklist = checkLists[index];
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 20),
                    child: ChecklistCard(
                      icon: checklist.icon,
                      title: checklist.title,
                      points: checklist.points,
                      isCheck: checklist.isChecked,
                      action: checklist.action,
                    ),
                  );
                },
                childCount: checkLists.length,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class ChecklistModel {
  final String icon;
  final String title;
  final num points;
  final bool isChecked;
  final String action;

  ChecklistModel({
    required this.icon,
    required this.title,
    required this.points,
    required this.isChecked,
    required this.action,
  });
}

final checkLists = [
  ChecklistModel(
    icon: AppIcons.prayerFilled,
    title: 'Performing Salah 5 times a day',
    points: 5,
    isChecked: false,
    action: 'prayer',
  ),
  ChecklistModel(
      icon: AppIcons.fasting,
      title: 'Fasting for a day',
      points: 3,
      isChecked: false,
      action: 'fasting'),
  ChecklistModel(
      icon: AppIcons.tasbih,
      title: 'Complete 100 Dikhr per session',
      points: 0.5,
      isChecked: false,
      action: 'tasbih'),
  ChecklistModel(
      icon: AppIcons.sunnah,
      title: 'Performing Sunnah',
      points: 1,
      isChecked: false,
      action: 'sunnah'),
  ChecklistModel(
      icon: AppIcons.quranFilled,
      title: 'Reciting Quran for 30 minutes a day',
      points: 1,
      isChecked: false,
      action: 'quran'),
  ChecklistModel(
      icon: AppIcons.books,
      title: 'Reading Hadiths',
      points: 1,
      isChecked: false,
      action: 'hadith'),
  ChecklistModel(
    icon: AppIcons.mecca,
    title: 'Performing Hajj or Ummah',
    points: 10,
    isChecked: false,
    action: 'hajj',
  ),
];
