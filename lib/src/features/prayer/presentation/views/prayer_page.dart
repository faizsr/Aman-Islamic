import 'dart:developer';

import 'package:aman_mobile/src/features/prayer/presentation/views/hajj_and_ummrah_view.dart';
import 'package:aman_mobile/src/features/prayer/presentation/views/salah_view.dart';
import 'package:aman_mobile/src/features/prayer/presentation/widgets/prayer_page_appbar.dart';
import 'package:flutter/material.dart';

final ValueNotifier<int> prayerTabIndex = ValueNotifier<int>(0);

class PrayerPage extends StatefulWidget {
  const PrayerPage({super.key});

  @override
  State<PrayerPage> createState() => _PrayerPageState();
}

class _PrayerPageState extends State<PrayerPage>
    with SingleTickerProviderStateMixin {
  late TabController controller;
  late List<Widget> tabBarViews;

  @override
  void initState() {
    log('On Init State');
    controller = TabController(length: 2, vsync: this);
    controller.index = 0;
    tabBarViews = [const SalahView(), HajjAndUmmrahView()];
    // For navigating to youtube video page
    prayerTabIndex.value = 0;
    prayerTabIndex.addListener(() {
      log('Inside');
      if (mounted) {
        log('Inside Working');
        controller.animateTo(prayerTabIndex.value);
      }
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: PrayerPageAppbar(tabController: controller),
      body: TabBarView(
        physics: BouncingScrollPhysics(),
        controller: controller,
        children: tabBarViews,
      ),
    );
  }
}
