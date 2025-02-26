import 'package:aman_mobile/src/core/helper/responsive_helper.dart';
import 'package:aman_mobile/src/core/utils/constants/app_constants.dart';
import 'package:aman_mobile/src/core/utils/constants/app_icons.dart';
import 'package:aman_mobile/src/features/profile/presentation/widgets/checklist_card.dart';
import 'package:aman_mobile/src/features/profile/presentation/widgets/daily_checklist_appbar.dart';
import 'package:flutter/material.dart';

class DailyChecklistPage extends StatelessWidget {
  const DailyChecklistPage({super.key});

  @override
  Widget build(BuildContext context) {
    double h = ResponsiveHelper.getHeight(context);

    return Scaffold(
      body: Column(
        children: [
          DailyChecklistAppbar(h: h),
          ListView.separated(
            shrinkWrap: true,
            itemCount: checkLists.length,
            physics: const NeverScrollableScrollPhysics(),
            separatorBuilder: (context, index) => vSpace16,
            padding: EdgeInsets.all(16),
            itemBuilder: (context, index) {
              final checklist = checkLists[index];
              return ChecklistCard(
                icon: checklist.icon,
                title: checklist.title,
                points: checklist.points,
                isCheck: checklist.isChecked,
              );
            },
          )
        ],
      ),
    );
  }
}

class ChecklistModel {
  final String icon;
  final String title;
  final double points;
  final bool isChecked;

  ChecklistModel({
    required this.icon,
    required this.title,
    required this.points,
    required this.isChecked,
  });
}

final checkLists = [
  ChecklistModel(
    icon: AppIcons.prayerFilled,
    title: 'Performing Salah 5 times a day',
    points: 5,
    isChecked: false,
  ),
  ChecklistModel(
    icon: AppIcons.tasbih,
    title: 'Complete 100 Dikhr per session',
    points: 0.5,
    isChecked: false,
  ),
  ChecklistModel(
    icon: AppIcons.sunnah,
    title: 'Performing Sunnah',
    points: 1,
    isChecked: false,
  ),
  ChecklistModel(
    icon: AppIcons.quranFilled,
    title: 'Reciting Quran for 30 minutes a day',
    points: 1,
    isChecked: false,
  ),
  ChecklistModel(
    icon: AppIcons.books,
    title: 'Reading Hadiths',
    points: 1,
    isChecked: false,
  ),
  ChecklistModel(
    icon: AppIcons.mecca,
    title: 'Performing Hajj or Ummah',
    points: 1,
    isChecked: false,
  ),
];
