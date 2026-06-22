import 'package:aman_mobile/src/core/common/custom_appbar.dart';
import 'package:aman_mobile/src/core/common/k_circular_loading.dart';
import 'package:aman_mobile/src/core/common/k_icon_button.dart';
import 'package:aman_mobile/src/core/router/app_router_constants.dart';
import 'package:aman_mobile/src/core/utils/constants/app_icons.dart';
import 'package:aman_mobile/src/features/auth/presentation/controllers/auth_controller.dart';
import 'package:aman_mobile/src/features/quran/presentation/controllers/audio_controller.dart';
import 'package:aman_mobile/src/features/quran/presentation/controllers/quran_controller.dart';
import 'package:aman_mobile/src/features/quran/presentation/widgets/juz_list_view.dart';
import 'package:aman_mobile/src/features/quran/presentation/widgets/surah_juz_audio_controller.dart';
import 'package:aman_mobile/src/features/quran/presentation/widgets/surah_list_view.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class QuranSurahPage extends StatefulWidget {
  const QuranSurahPage({super.key});

  @override
  State<QuranSurahPage> createState() => _QuranSurahPageState();
}

class _QuranSurahPageState extends State<QuranSurahPage> {
  final quranCtlr = Get.find<QuranController>();
  final audioCtlr = Get.find<AudioController>();
  final authCtlr = Get.find<AuthController>();
  // final _scrollController = ScrollController();

  // static const int _pageSize = 10;
  // int _currentLastIndex = _pageSize;
  late DateTime startTime;

  @override
  void initState() {
    super.initState();
    startTime = DateTime.now();
    // _scrollController.addListener(_onScroll);
  }

  @override
  void dispose() {
    // Checking logged in status
    if (authCtlr.loggedInStatus.value) {
      final endTime = DateTime.now();
      quranCtlr.saveDuration(startTime, endTime);
    }
    // _scrollController.dispose();
    audioCtlr.disposePlayer();
    super.dispose();
  }

  // void _onScroll() {
  //   final position = _scrollController.position;
  //   if (position.pixels > position.maxScrollExtent - 400) {
  //     loadMoreAyahs();
  //   }
  // }

  // void loadMoreAyahs() {
  //   final isJuz = quranCtlr.isJuz.value;
  //   int totalAyahs = 0;
  //   if (isJuz) {
  //     final juzSurahs = quranCtlr.juzSurahs;
  //     for (var juzSurah in juzSurahs) {
  //       totalAyahs += juzSurah.ayahs.length;
  //     }
  //     if (_currentLastIndex < totalAyahs) {
  //       _currentLastIndex = math.min(_currentLastIndex + _pageSize, totalAyahs);
  //       setState(() {});
  //     }
  //   } else {
  //     totalAyahs = quranCtlr.surah.value.ayahs.length;
  //     if (_currentLastIndex < totalAyahs) {
  //       _currentLastIndex = math.min(_currentLastIndex + _pageSize, totalAyahs);
  //       setState(() {});
  //     }
  //   }
  // }

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      final isJuz = quranCtlr.isJuz.value;

      return Scaffold(
        appBar: buildAppbar(),
        body: Obx(() {
          if (audioCtlr.isLoading.value) {
            return const KCircularLoading();
          }
          if (!isJuz) {
            return SurahListView();
          }
          if (isJuz) {
            return JuzListView(currentLastIndex: 0);
          }
          return SizedBox.shrink();
        }),
        bottomNavigationBar: const SurahJuzAudioController(),
      );
    });
  }

  CustomAppbar buildAppbar() {
    final isJuz = quranCtlr.isJuz.value;
    final surah = quranCtlr.surah.value;
    int juzNo = 0;
    if (isJuz) {
      juzNo = quranCtlr.juzSurahs[0].ayahs[0].juz;
    }

    return CustomAppbar(
      title: isJuz ? 'Juz $juzNo' : surah.enName,
      subTitle: isJuz ? '' : 'Juz ${surah.ayahs[0].juz}',
      centerTitle: isJuz,
      borderLight: true,
      bgColor: Theme.of(context).primaryColor,
      actions: [
        KIconButton(
          iconSize: 20,
          icon: AppIcons.settings,
          color: Theme.of(context).textTheme.labelLarge!.color,
          onPressed: () => Get.toNamed(AppRouterConstants.quranSettings),
        ),
      ],
    );
  }
}
