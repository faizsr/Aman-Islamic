import 'package:aman_mobile/src/core/styles/app_colors.dart';
import 'package:aman_mobile/src/core/utils/constants/app_constants.dart';
import 'package:aman_mobile/src/features/home/presentation/widgets/home/home_all_prayer_time_card.dart';
import 'package:aman_mobile/src/features/home/presentation/widgets/home/home_earn_iman_points.dart';
import 'package:aman_mobile/src/features/home/presentation/widgets/home/home_feature_list_card.dart';
import 'package:aman_mobile/src/features/home/presentation/widgets/home/home_header.dart';
import 'package:aman_mobile/src/features/home/presentation/widgets/home/home_news_section.dart';
import 'package:aman_mobile/src/features/home/presentation/widgets/home/home_prayer_time_location_card.dart';
import 'package:aman_mobile/src/features/home/presentation/widgets/home/home_ummah_section.dart';
import 'package:flutter/material.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(toolbarHeight: 0, backgroundColor: AppColors.white),
      body: SafeArea(
        child: ListView(
          children: const [
            Padding(
              padding: EdgeInsets.fromLTRB(14, 14, 14, 0),
              child: Column(
                children: [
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
            ),
            HomeEarnImanPoints(),
            vSpace24,
            HomeNewsSection(),
            vSpace20,
          ],
        ),
      ),
    );
  }
}
