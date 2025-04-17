import 'package:aman_mobile/src/core/common/refresh_widget.dart';
import 'package:aman_mobile/src/core/network/network_controller.dart';
import 'package:aman_mobile/src/core/styles/app_textstyles.dart';
import 'package:aman_mobile/src/core/utils/constants/app_constants.dart';
import 'package:aman_mobile/src/features/calendar/presentation/controllers/calendar_controller.dart';
import 'package:aman_mobile/src/features/home/presentation/controllers/home_controller.dart';
import 'package:aman_mobile/src/features/home/presentation/controllers/prayer_times_controller.dart';
import 'package:aman_mobile/src/features/home/presentation/widgets/home/home_all_prayer_time_card.dart';
import 'package:aman_mobile/src/features/home/presentation/widgets/home/home_daily_hadith_card.dart';
import 'package:aman_mobile/src/features/home/presentation/widgets/home/home_earn_iman_points.dart';
import 'package:aman_mobile/src/features/home/presentation/widgets/home/home_feature_list_card.dart';
import 'package:aman_mobile/src/features/home/presentation/widgets/home/home_header.dart';
import 'package:aman_mobile/src/features/home/presentation/widgets/home/home_nearest_masjid_card.dart';
import 'package:aman_mobile/src/features/home/presentation/widgets/home/home_next_prayer_card.dart';
import 'package:aman_mobile/src/features/prayer/presentation/widgets/hajj/youtube_video_preview.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pull_to_refresh_flutter3/pull_to_refresh_flutter3.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final refreshCtlr = RefreshController();
    final homeCtlr = Get.find<HomeController>();
    final calendarCtlr = Get.find<CalendarController>();
    final prayerTimesCtlr = Get.find<PrayerTimesController>();
    final networkCtlr = Get.find<NetworkController>();
    final separator = Get.isDarkMode ? dHSeperator : lHSeperator;

    return Scaffold(
      appBar: AppBar(toolbarHeight: 0),
      body: RefreshWidget(
        refreshController: refreshCtlr,
        onRefresh: () async {
          if (networkCtlr.isConnected.value) {
            homeCtlr.fetchDailyHadith();
            calendarCtlr.fetchByYear();
            await homeCtlr.getCurrentLocation();
            await prayerTimesCtlr.fetchCurrentYearPrayerTimes(true);
          }
          refreshCtlr.refreshCompleted();
        },
        child: ListView(
          physics: const BouncingScrollPhysics(),
          children: [
            Padding(
              padding: EdgeInsets.fromLTRB(16, 16, 16, 0),
              child: Column(
                children: [
                  HomeHeader(),
                  vSpace16,
                  HomeNextPrayerCard(),
                  vSpace16,
                  HomeAllPrayerTimeCard(),
                  vSpace16,
                  HomeFeatureListCard(),
                  vSpace16,
                  HomeNearestMasjidCard(),
                  vSpace20,
                  HomeDailyHadithCard(),
                  vSpace28,
                  // HomeDailyChecklistStatusCard(),
                  // vSpace20,
                  separator,
                  vSpace20,
                ],
              ),
            ),
            HomeEarnImanPoints(),
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 24, 16, 20),
              child: separator,
            ),
            buildLiveVideos(context),
          ],
        ),
      ),
    );
  }

  Widget buildLiveVideos(BuildContext context) {
    return Padding(
      padding: EdgeInsets.fromLTRB(16, 0, 16, 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Watch Live',
            style: AppTextstyles.subTitlemd.copyWith(
              color: Theme.of(context).colorScheme.onPrimary,
              height: 1,
            ),
          ),
          vSpace8,
          YoutubeVideoPreview(
            title: 'Makkah Live',
            videoId: 'pnf7icrlXjc',
          ),
          vSpace16,
          YoutubeVideoPreview(
            title: 'Madina Live',
            videoId: 'rHWSRMcGGBQ',
          ),
        ],
      ),
    );
  }
}
