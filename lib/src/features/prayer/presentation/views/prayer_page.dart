import 'package:aman_mobile/src/features/prayer/presentation/views/hajj_and_ummrah_view.dart';
import 'package:aman_mobile/src/features/prayer/presentation/views/salah_view.dart';
import 'package:aman_mobile/src/features/prayer/presentation/widgets/prayer_page_appbar.dart';
import 'package:flutter/material.dart';

class PrayerPage extends StatelessWidget {
  const PrayerPage({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: const PrayerPageAppbar(),
        body: TabBarView(
          children: [
            const SalahView(),
            HajjAndUmmrahView(),
          ],
        ),
      ),
    );
  }
}
