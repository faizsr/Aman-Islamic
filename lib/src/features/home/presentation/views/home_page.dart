import 'package:aman_mobile/src/core/styles/app_colors.dart';
import 'package:aman_mobile/src/core/styles/app_textstyles.dart';
import 'package:aman_mobile/src/core/utils/constants/app_constants.dart';
import 'package:aman_mobile/src/features/home/presentation/widgets/home/home_all_prayer_time_card.dart';
import 'package:aman_mobile/src/features/home/presentation/widgets/home/home_earn_iman_points.dart';
import 'package:aman_mobile/src/features/home/presentation/widgets/home/home_feature_list_card.dart';
import 'package:aman_mobile/src/features/home/presentation/widgets/home/home_header.dart';
import 'package:aman_mobile/src/features/home/presentation/widgets/home/home_next_prayer_card.dart';
import 'package:aman_mobile/src/features/prayer/presentation/widgets/hajj/youtube_video_card.dart';
import 'package:flutter/material.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(toolbarHeight: 0, backgroundColor: AppColors.white),
      body: SafeArea(
        child: ListView(
          physics: const BouncingScrollPhysics(),
          children: [
            Padding(
              padding: EdgeInsets.fromLTRB(14, 14, 14, 0),
              child: Column(
                children: [
                  HomeHeader(),
                  vSpace16,
                  HomeNextPrayerCard(),
                  vSpace16,
                  HomeAllPrayerTimeCard(),
                  vSpace16,
                  HomeFeatureListCard(),
                  // vSpace20,
                  // HomeUmmahSection(),
                  vSpace20,
                ],
              ),
            ),
            HomeEarnImanPoints(),
            vSpace20,
            // HomeNewsSection(),
            // vSpace20,
            buildLiveVideos(),
          ],
        ),
      ),
    );
  }

  Widget buildLiveVideos() {
    return Padding(
      padding: EdgeInsets.fromLTRB(14, 0, 14, 14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Watch Live',
            style: AppTextstyles.subTitleLg,
          ),
          vSpace4,
          YoutubeVideoCard(
            thumbnail: true,
            title: 'Makkah Live',
            videoId: 'tko4c06NJeA',
          ),
          vSpace16,
          YoutubeVideoCard(
            thumbnail: true,
            title: 'Madina Live',
            videoId: 'j_JS9cYi234',
          ),
        ],
      ),
    );
  }
}
