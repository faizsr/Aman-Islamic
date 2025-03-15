import 'package:aman_mobile/src/core/navigation/widgets/bottom_nav.dart';
import 'package:aman_mobile/src/core/navigation/widgets/indexed_stack_transition_switcher.dart';
import 'package:aman_mobile/src/features/home/presentation/views/home_page.dart';
import 'package:aman_mobile/src/features/prayer/presentation/views/prayer_page.dart';
import 'package:aman_mobile/src/features/profile/presentation/views/profile_page.dart';
import 'package:aman_mobile/src/features/quran/presentation/views/quran_page.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

ValueNotifier<int> indexChangeNotifier = ValueNotifier(0);

class BottomNavPage extends StatefulWidget {
  const BottomNavPage({super.key});

  @override
  State<BottomNavPage> createState() => _BottomNavPageState();
}

class _BottomNavPageState extends State<BottomNavPage> {
  List<Widget> pages = const [
    HomePage(),
    PrayerPage(),
    QuranPage(),
    ProfilePage(),
  ];

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder(
      valueListenable: indexChangeNotifier,
      builder: (context, int index, child) {
        return PopScope(
          canPop: index == 0,
          onPopInvokedWithResult: (didPop, result) {
            if (index == 0) {
              Get.back();
              return;
            }
            indexChangeNotifier.value = 0;
            return;
          },
          child: Scaffold(
            // extendBody: true,
            // resizeToAvoidBottomInset: false,
            body: IndexedTransitionSwitcher(
              index: index,
              children: pages,
              transitionBuilder: (child, animation1, animation2) {
                return FadeTransition(
                  opacity: animation1,
                  child: child,
                );
              },
            ),

            // ===== Bottom navigation bar =====
            bottomNavigationBar: const BottomNav(),
          ),
        );
      },
    );
  }
}
