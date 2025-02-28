import 'dart:math' as math;

import 'package:aman_mobile/src/core/common/custom_appbar.dart';
import 'package:aman_mobile/src/core/common/k_circular_loading.dart';
import 'package:aman_mobile/src/core/styles/app_colors.dart';
import 'package:aman_mobile/src/core/utils/constants/app_icons.dart';
import 'package:aman_mobile/src/features/quran/presentation/controllers/audio_controller.dart';
import 'package:aman_mobile/src/features/quran/presentation/controllers/quran_controller.dart';
import 'package:aman_mobile/src/features/quran/presentation/widgets/juz_list_view.dart';
import 'package:aman_mobile/src/features/quran/presentation/widgets/surah_juz_audio_controller.dart';
import 'package:aman_mobile/src/features/quran/presentation/widgets/surah_list_view.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconify_flutter/iconify_flutter.dart';

class QuranSurahPage extends StatefulWidget {
  const QuranSurahPage({super.key});

  @override
  State<QuranSurahPage> createState() => _QuranSurahPageState();
}

class _QuranSurahPageState extends State<QuranSurahPage> {
  final quranCtlr = Get.find<QuranController>();
  final audioCtlr = Get.find<AudioController>();
  final _scrollController = ScrollController();

  static const int _pageSize = 10;
  int _currentLastIndex = _pageSize;
  late DateTime startTime;

  @override
  void initState() {
    super.initState();
    startTime = DateTime.now();
    _scrollController.addListener(_onScroll);
    // AutoScroll based on audio playing
    // audioCtlr.currentPositionStream.value.listen(
    //   (event) => _scrollToPosition(event ?? -1),
    // );
  }

  @override
  void dispose() {
    final endTime = DateTime.now();
    quranCtlr.saveDuration(startTime, endTime);
    _scrollController.dispose();
    audioCtlr.stopAudio();
    super.dispose();
  }

  // void _scrollToPosition(int position) {
  //   if (position >= 0 && position < _currentLastIndex) {
  //     final double offset = position * 100.0;
  //     _scrollController.animateTo(
  //       offset,
  //       duration: const Duration(milliseconds: 300),
  //       curve: Curves.easeInOut,
  //     );
  //   }
  // }

  void _onScroll() {
    final position = _scrollController.position;
    if (position.pixels > position.maxScrollExtent - 400) {
      loadMoreAyahs();
    }
  }

  void loadMoreAyahs() {
    final isJuz = quranCtlr.isJuz.value;
    int totalAyahs = 0;
    if (isJuz) {
      final juzSurahs = quranCtlr.juzSurahs;
      for (var juzSurah in juzSurahs) {
        totalAyahs += juzSurah.ayahs.length;
      }
      if (_currentLastIndex < totalAyahs) {
        _currentLastIndex = math.min(_currentLastIndex + _pageSize, totalAyahs);
        setState(() {});
      }
    } else {
      totalAyahs = quranCtlr.surah.value.ayahs.length;
      if (_currentLastIndex < totalAyahs) {
        _currentLastIndex = math.min(_currentLastIndex + _pageSize, totalAyahs);
        setState(() {});
      }
    }
  }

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
          return ListView(
            controller: _scrollController,
            children: [
              if (!isJuz) SurahListView(currentLastIndex: _currentLastIndex),
              if (isJuz) JuzListView(currentLastIndex: _currentLastIndex),
            ],
          );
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
      bgColor: AppColors.white,
      centerTitle: isJuz,
      borderLight: true,
      actions: [
        IconButton(
          onPressed: () {},
          icon: Iconify(AppIcons.settings, size: 20, color: AppColors.black),
        ),
      ],
    );
  }
}
