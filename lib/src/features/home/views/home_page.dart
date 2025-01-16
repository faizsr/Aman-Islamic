import 'package:aman_mobile/src/core/styles/app_colors.dart';
import 'package:aman_mobile/src/core/utils/constants/app_constants.dart';
import 'package:aman_mobile/src/features/home/widgets/home_all_prayer_time_card.dart';
import 'package:aman_mobile/src/features/home/widgets/home_earn_iman_points.dart';
import 'package:aman_mobile/src/features/home/widgets/home_feature_list_card.dart';
import 'package:aman_mobile/src/features/home/widgets/home_header.dart';
import 'package:aman_mobile/src/features/home/widgets/home_news_section.dart';
import 'package:aman_mobile/src/features/home/widgets/home_prayer_time_location_card.dart';
import 'package:aman_mobile/src/features/home/widgets/home_ummah_section.dart';
import 'package:flutter/material.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(toolbarHeight: 0, backgroundColor: AppColors.white),
      body: SafeArea(
        child: ListView(
          children: [
            ListView(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              padding: const EdgeInsets.fromLTRB(14, 14, 14, 0),
              children: const [
                HomeHeader(),
                vSpace16,
                HomePrayerTimeLocationCard(),
                vSpace16,
                HomeAllPrayerTimeCard(),
                vSpace16,
                HomeFeatureListCard(),
                vSpace20,
                HomeUmmahSection(),
                vSpace20,
              ],
            ),
            const HomeEarnImanPoints(),
            vSpace24,
            const HomeNewsSection(),
            vSpace20,
          ],
        ),
      ),
    );
  }
}
