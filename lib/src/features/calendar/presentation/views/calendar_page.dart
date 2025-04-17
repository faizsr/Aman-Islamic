import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:aman_mobile/src/core/common/custom_appbar.dart';
import 'package:aman_mobile/src/core/common/k_circular_loading.dart';
import 'package:aman_mobile/src/core/styles/app_colors.dart';
import 'package:aman_mobile/src/core/utils/constants/app_constants.dart';
import 'package:aman_mobile/src/features/calendar/presentation/controllers/calendar_controller.dart';
import 'package:aman_mobile/src/features/calendar/presentation/widgets/calendar_date_widget.dart';
import 'package:aman_mobile/src/features/calendar/presentation/widgets/calendar_prayer_times_widget.dart';
import 'package:aman_mobile/src/features/calendar/presentation/widgets/calendar_widget.dart';

class CalendarPage extends StatelessWidget {
  const CalendarPage({super.key});

  @override
  Widget build(BuildContext context) {
    final calendarCtlr = Get.find<CalendarController>();

    return Scaffold(
      appBar: buildAppbar(),
      body: Obx(() {
        if (calendarCtlr.isLoading.value) {
          return const KCircularLoading();
        }
        return Column(
          children: [
            Container(
              padding: EdgeInsets.all(8),
              color: AppColors.green,
              child: Column(
                children: [
                  vSpace4,
                  const CalendarWidget(isBgDark: true),
                  vSpace2,
                ],
              ),
            ),
            Expanded(
              child: Stack(
                children: [
                  Container(color: AppColors.green),
                  Container(
                    decoration: BoxDecoration(
                      color: Theme.of(context).primaryColor,
                      borderRadius: BorderRadius.vertical(
                        top: Radius.circular(12),
                      ),
                    ),
                    child: DefaultTabController(
                      length: 2,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          buildTabbar(context),
                          buildTabbarViews(),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        );
      }),
    );
  }

  Expanded buildTabbarViews() {
    return Expanded(
      child: TabBarView(
        children: [
          const CalendarPrayerTimes(),
          const CalendarDateWidget(),
        ],
      ),
    );
  }

  TabBar buildTabbar(BuildContext context) {
    return TabBar(
      padding: const EdgeInsets.all(2),
      indicatorSize: TabBarIndicatorSize.tab,
      indicatorPadding: const EdgeInsets.all(6),
      indicatorWeight: 0,
      indicator: BoxDecoration(
        color: AppColors.green,
        borderRadius: BorderRadius.circular(8),
      ),
      dividerHeight: 0,
      labelStyle: Theme.of(context)
          .textTheme
          .labelLarge
          ?.copyWith(fontFamily: sfPro, color: AppColors.white),
      unselectedLabelStyle:
          Theme.of(context).textTheme.labelLarge?.copyWith(fontFamily: sfPro),
      tabs: const [
        Tab(text: 'Prayer Times'),
        Tab(text: 'Info'),
      ],
    );
  }

  PreferredSize buildAppbar() {
    final calendarCtlr = Get.find<CalendarController>();

    return PreferredSize(
      preferredSize: const Size.fromHeight(kToolbarHeight),
      child: Obx(() {
        final currentDay = calendarCtlr.monthData.value;
        final gregorian = currentDay.date?.gregorian;
        final hijri = currentDay.date?.hijri;
        String title = gregorian != null
            ? '${gregorian.month['en']}, ${gregorian.year}'
            : '';
        String subTitle =
            hijri != null ? "${hijri.month["en"]}, ${hijri.year}" : '';

        return CustomAppbar(
          title: title,
          subTitle: subTitle,
          bgColor: AppColors.green,
          border: false,
          titleWhite: true,
        );
      }),
    );
  }
}
