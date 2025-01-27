import 'package:aman_mobile/src/core/common/custom_appbar.dart';
import 'package:aman_mobile/src/core/styles/app_colors.dart';
import 'package:aman_mobile/src/core/utils/constants/app_constants.dart';
import 'package:aman_mobile/src/core/utils/constants/app_icons.dart';
import 'package:aman_mobile/src/features/quran/presentation/widgets/ayat_tile.dart';
import 'package:aman_mobile/src/features/quran/presentation/widgets/surah_juz_audio_control_widget.dart';
import 'package:flutter/material.dart';
import 'package:iconify_flutter/iconify_flutter.dart';

class QuranSurahPage extends StatelessWidget {
  const QuranSurahPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.lightGreen,
      appBar: buildAppbar(),
      body: ListView.separated(
        itemCount: 10,
        separatorBuilder: (context, index) => separator2,
        itemBuilder: (context, index) {
          return const AyatTile();
        },
      ),
      bottomNavigationBar: const SurahJuzAudioControlWidget(),
    );
  }

  CustomAppbar buildAppbar() {
    return CustomAppbar(
      title: 'Al-Faathiha',
      subTitle: 'Juz 1',
      actions: [
        IconButton(
          onPressed: () {},
          icon: Iconify(AppIcons.settings, size: 20, color: AppColors.black),
        ),
      ],
    );
  }
}
