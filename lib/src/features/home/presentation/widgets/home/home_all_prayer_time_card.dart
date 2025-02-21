import 'dart:math';

import 'package:aman_mobile/src/core/common/k_check_box.dart';
import 'package:aman_mobile/src/core/helper/date_helper.dart';
import 'package:aman_mobile/src/core/helper/responsive_helper.dart';
import 'package:aman_mobile/src/core/styles/app_colors.dart';
import 'package:aman_mobile/src/core/utils/constants/app_assets.dart';
import 'package:aman_mobile/src/core/utils/constants/app_constants.dart';
import 'package:aman_mobile/src/features/calender/data/models/calender_day_model.dart';
import 'package:aman_mobile/src/features/home/presentation/controllers/prayer_times_controller.dart';
import 'package:aman_mobile/src/features/home/presentation/utils/prayer_dummy_data.dart';
import 'package:aman_mobile/src/features/home/presentation/widgets/home/home_calender_date_switcher.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconify_flutter/iconify_flutter.dart';

class HomeAllPrayerTimeCard extends StatefulWidget {
  const HomeAllPrayerTimeCard({
    super.key,
  });

  @override
  State<HomeAllPrayerTimeCard> createState() => _HomeAllPrayerTimeCardState();
}

class _HomeAllPrayerTimeCardState extends State<HomeAllPrayerTimeCard> {
  final prayerTimesCtlr = Get.find<PrayerTimesController>();
  List<PrayerTestModel> prayerData = [];

  @override
  void initState() {
    prayerData.addAll(prayerDummyData);
    prayerData.removeAt(1);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    double h = ResponsiveHelper.getHeight(context);

    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [AppColors.lightGreen, AppColors.green],
        ),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Stack(
        children: [
          buildBackground(),
          Obx(() {
            if (prayerTimesCtlr.isLoading.value) {
              return buildTimesCard(h, true);
            }
            return buildTimesCard(h);
          }),
        ],
      ),
    );
  }

  Padding buildTimesCard(double h, [bool isLoading = false]) {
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
              height: h * 0.26,
              child: isLoading
                  ? buildPageView(context)
                  : PageView.builder(
                      controller: prayerTimesCtlr.pageController.value,
                      itemCount: prayerTimesCtlr.daysList.length,
                      onPageChanged: (value) {
                        prayerTimesCtlr.changeDate(value);
                      },
                      itemBuilder: (context, index) {
                        final day = prayerTimesCtlr.daysList[index];
                        return buildPageView(context, day);
                      },
                    ),
            ),
          )
        ],
      ),
    );
  }

  Padding buildPageView(BuildContext context, [DailyPrayer? day]) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(12, 0, 8, 0),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: List.generate(
          5,
          (index) {
            String prayerTime = '';
            if (day != null) {
              prayerTime = getTime(day, index);
            }
            var prayer = prayerData[index];
            return buildTimeTile(
              context: context,
              icon: prayer.icon,
              name: prayer.name,
              time: prayerTime,
              isDone: prayer.isDone,
              isSilent: prayer.isSilent,
            );
          },
        ),
      ),
    );
  }

  String getTime(DailyPrayer day, int index) {
    final timings = day.timings;
    final prayerTimes = [
      timings?.fajr,
      timings?.dhuhr,
      timings?.asr,
      timings?.maghrib,
      timings?.isha
    ];
    final prayerTime = convert24To12Format(prayerTimes[index] ?? '');
    return prayerTime;
  }

  Widget buildTimeTile({
    required BuildContext context,
    required String name,
    required String icon,
    bool isSilent = false,
    required String time,
    bool isDone = false,
  }) {
    return Row(
      children: [
        SizedBox(
          width: 20,
          height: 20,
          child: Iconify(icon),
        ),
        hSpace12,
        Text(
          name,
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
        hSpace8,
        const KCheckBox(),
      ],
    );
  }

  Positioned buildBackground() {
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
}
