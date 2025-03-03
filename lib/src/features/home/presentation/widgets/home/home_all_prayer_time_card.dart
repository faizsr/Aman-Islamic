import 'dart:math';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconify_flutter/iconify_flutter.dart';

import 'package:aman_mobile/src/core/common/k_check_box.dart';
import 'package:aman_mobile/src/core/helper/date_helper.dart';
import 'package:aman_mobile/src/core/helper/responsive_helper.dart';
import 'package:aman_mobile/src/core/router/app_router_constants.dart';
import 'package:aman_mobile/src/core/styles/app_colors.dart';
import 'package:aman_mobile/src/core/utils/constants/app_assets.dart';
import 'package:aman_mobile/src/core/utils/constants/app_constants.dart';
import 'package:aman_mobile/src/features/auth/presentation/controllers/auth_controller.dart';
import 'package:aman_mobile/src/features/calender/data/models/calender_day_model.dart';
import 'package:aman_mobile/src/features/home/presentation/controllers/prayer_times_controller.dart';
import 'package:aman_mobile/src/features/home/presentation/controllers/reward_controller.dart';
import 'package:aman_mobile/src/features/home/presentation/utils/prayer_dummy_data.dart';
import 'package:aman_mobile/src/features/home/presentation/widgets/home/home_calender_date_switcher.dart';
import 'package:intl/intl.dart';

class HomeAllPrayerTimeCard extends StatefulWidget {
  const HomeAllPrayerTimeCard({super.key});

  @override
  State<HomeAllPrayerTimeCard> createState() => _HomeAllPrayerTimeCardState();
}

class _HomeAllPrayerTimeCardState extends State<HomeAllPrayerTimeCard> {
  final _prayerTimesCtlr = Get.find<PrayerTimesController>();
  final _rewardCtlr = Get.find<RewardController>();
  final _authCtlr = Get.find<AuthController>();

  late final List<PrayerTestModel> _prayerData;

  @override
  void initState() {
    super.initState();
    // Initialize prayer data once
    _prayerData = List.from(prayerDummyData)..removeAt(1);
  }

  /// Handles page change in a more efficient way without isolates
  void _handlePageChange(int pageIndex) {
    _prayerTimesCtlr.changeDate(pageIndex);
    final day = _prayerTimesCtlr.daysList[pageIndex];
    _rewardCtlr.onDateChange(day);
  }

  @override
  Widget build(BuildContext context) {
    final double height = ResponsiveHelper.getHeight(context);

    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [AppColors.lightGreen, AppColors.green],
        ),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Stack(
        children: [
          _buildBackground(),
          Obx(() {
            return _prayerTimesCtlr.isLoading.value
                ? _buildTimesCard(height, true)
                : _buildTimesCard(height);
          }),
        ],
      ),
    );
  }

  Padding _buildTimesCard(double height, [bool isLoading = false]) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(14, 12, 14, 14),
      child: Column(
        children: [
          const CalenderDateSwitcher(),
          vSpace8,
          Container(
            decoration: BoxDecoration(
              color: AppColors.teal,
              borderRadius: BorderRadius.circular(6),
            ),
            child: SizedBox(
              height: 248,
              child: isLoading
                  ? _buildPageView(context)
                  : PageView.builder(
                      controller: _prayerTimesCtlr.pageController.value,
                      itemCount: _prayerTimesCtlr.daysList.length,
                      onPageChanged: _handlePageChange,
                      physics: const BouncingScrollPhysics(),
                      itemBuilder: (context, index) => _buildPageView(
                        context,
                        _prayerTimesCtlr.daysList[index],
                      ),
                    ),
            ),
          )
        ],
      ),
    );
  }

  Widget _buildPageView(BuildContext context, [DailyPrayer? day]) {
    return Obx(() {
      final calender = _rewardCtlr.currentCalender.value;
      final prayerChecklists = [
        calender.fajr,
        calender.dhuhr,
        calender.asr,
        calender.maghrib,
        calender.isha
      ];

      // Calculate next prayer index once
      int nextPrayerIndex = 0;
      if (day != null) {
        final timings = day.timings;
        final prayerTimes = [
          timings?.fajr ?? '',
          timings?.dhuhr ?? '',
          timings?.asr ?? '',
          timings?.maghrib ?? '',
          timings?.isha ?? ''
        ];
        nextPrayerIndex = getNextPrayerIndex(prayerTimes);
      }

      return Padding(
        padding: const EdgeInsets.all(4),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: List.generate(
            5,
            (index) {
              String prayerTime = '';
              if (day != null) {
                prayerTime = _getPrayerTime(day, index);
              }

              final prayer = _prayerData[index];

              return _buildTimeTile(
                context: context,
                day: day,
                icon: prayer.icon,
                name: prayer.name,
                time: prayerTime,
                isSilent: prayer.isSilent,
                isDone: prayerChecklists[index],
                isNext: index == nextPrayerIndex,
              );
            },
          ),
        ),
      );
    });
  }

  Widget _buildTimeTile({
    required BuildContext context,
    required PrayerNamesEnum name,
    required String icon,
    required String time,
    required bool isDone,
    required bool isNext,
    bool isSilent = false,
    DailyPrayer? day,
  }) {
    final now = DateFormat('dd-MM-yyyy').format(DateTime.now());
    return Container(
      height: 45,
      padding: const EdgeInsets.fromLTRB(8, 0, 0, 0),
      decoration: day != null && day.date?.gregorian.date == now
          ? BoxDecoration(
              color: isNext ? AppColors.lightGreen : null,
              border: isNext
                  ? Border.all(color: AppColors.black.withValues(alpha: 0.1))
                  : null,
              borderRadius: BorderRadius.circular(8),
            )
          : null,
      child: Row(
        children: [
          SizedBox(
            width: 20,
            height: 20,
            child: Iconify(icon),
          ),
          hSpace12,
          Text(
            name.name.capitalize!,
            style: Theme.of(context)
                .textTheme
                .bodyMedium
                ?.copyWith(color: AppColors.white),
          ),
          const Spacer(),
          Text(
            time,
            style: Theme.of(context).textTheme.labelLarge,
          ),
          hSpace2,
          KCheckBox(
            check: isDone,
            onPress: _authCtlr.loggedInStatus.value
                ? () {
                    if (day != null) {
                      _rewardCtlr.markPrayer(name, day, time);
                    } else {
                      debugPrint('Day is null');
                    }
                  }
                : () => Get.toNamed(AppRouterConstants.signInEmail),
          ),
        ],
      ),
    );
  }

  Positioned _buildBackground() {
    return Positioned(
      top: -30,
      left: -250,
      right: 250,
      child: IgnorePointer(
        child: Transform.scale(
          scale: 1.3,
          child: Transform.rotate(
            angle: pi / 40,
            child: Opacity(
              opacity: 0.5,
              child: Image.asset(
                AppAssets.artBoard,
                fit: BoxFit.cover,
              ),
            ),
          ),
        ),
      ),
    );
  }

  String _getPrayerTime(DailyPrayer day, int index) {
    final timings = day.timings;
    final prayerTimes = [
      timings?.fajr ?? '',
      timings?.dhuhr ?? '',
      timings?.asr ?? '',
      timings?.maghrib ?? '',
      timings?.isha ?? ''
    ];
    return convert24To12Format(prayerTimes[index]);
  }
}
