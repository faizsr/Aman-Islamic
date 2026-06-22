import 'package:aman_mobile/src/core/common/custom_appbar.dart';
import 'package:aman_mobile/src/core/common/custom_slider.dart';
import 'package:aman_mobile/src/core/styles/app_colors.dart';
import 'package:aman_mobile/src/core/utils/constants/app_constants.dart';
import 'package:aman_mobile/src/features/quran/data/data_sources/utils/quran_meta_data.dart';
import 'package:aman_mobile/src/features/quran/data/models/quran_settings_model.dart';
import 'package:aman_mobile/src/features/quran/presentation/controllers/quran_controller.dart';
import 'package:aman_mobile/src/features/quran/presentation/widgets/surah_list_view.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class QuranFontsizeEditorPage extends StatefulWidget {
  const QuranFontsizeEditorPage({super.key});

  @override
  State<QuranFontsizeEditorPage> createState() =>
      _QuranFontsizeEditorPageState();
}

class _QuranFontsizeEditorPageState extends State<QuranFontsizeEditorPage> {
  final quranCtlr = Get.find<QuranController>();
  final settings = QuranData.settingsData;
  late QuranSettings currentSettings;

  double _enTextSizeLevel = 1;
  double _enTextFontSize = 16;
  double _arTextSizeLevel = 1;
  double _arTextFontSize = 22;
  double _translatedTextSizeLevel = 1;
  int _currentRecitorIndex = 0;

  @override
  void initState() {
    // For Adjusting Translated Text
    currentSettings = quranCtlr.quranSettings.value;
    final recitors = settings['recitor'] as List;
    _currentRecitorIndex = recitors.indexWhere(
      (e) => e == currentSettings.textRecitor,
    );
    final fontSizes = settings['fontSize'][_currentRecitorIndex] as Map;
    _translatedTextSizeLevel = fontSizes.values
        .toList()
        .indexWhere((e) => e == currentSettings.translatedTextFontSize)
        .toDouble();
    _translatedTextSizeLevel++;

    // For Adjusting English Text
    _enTextFontSize = currentSettings.enTextFontSize;
    _enTextSizeLevel = (_enTextFontSize - 16) + 1;

    // For Adjusting Arabic Text
    _arTextFontSize = currentSettings.arTextFontSize;
    _arTextSizeLevel = (_arTextFontSize - 22) + 1;

    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppbar(
        title: 'Font Size',
        bgColor: Theme.of(context).primaryColor,
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                buildTitle('Arabic'),
                vSpace12,
                buildArTextSizeAdjustor(),
                vSpace20,
                buildTitle('Transliteration'),
                vSpace12,
                buildEnTextSizeAdjustor(),
                vSpace20,
                buildTitle('Translation'),
                vSpace12,
                buildTransTextSizeAdjustor(),
              ],
            ),
          ),
          vSpace8,
          Container(
            width: double.infinity,
            color: AppColors.teal.withValues(alpha: 0.2),
            padding: const EdgeInsets.fromLTRB(12, 8, 12, 8),
            child: buildTitle('Preview'),
          ),
          Expanded(child: SurahListView(audio: false)),
        ],
      ),
    );
  }

  Text buildTitle(String text) => Text(text);

  CustomSlider buildArTextSizeAdjustor() {
    return CustomSlider(
      value: _arTextSizeLevel,
      onChanged: (value) {
        double? fontsize;
        switch (value) {
          case 1:
            fontsize = 22;
          case 2:
            fontsize = 23;
          case 3:
            fontsize = 24;
          case 4:
            fontsize = 25;
        }
        quranCtlr.saveSettings(arFontSize: fontsize);
        setState(() => _arTextSizeLevel = value);
      },
    );
  }

  CustomSlider buildEnTextSizeAdjustor() {
    return CustomSlider(
      value: _enTextSizeLevel,
      onChanged: (value) {
        double? fontsize;
        switch (value) {
          case 1:
            fontsize = 16;
          case 2:
            fontsize = 17;
          case 3:
            fontsize = 18;
          case 4:
            fontsize = 19;
        }
        quranCtlr.saveSettings(enFontSize: fontsize);
        setState(() => _enTextSizeLevel = value);
      },
    );
  }

  CustomSlider buildTransTextSizeAdjustor() {
    return CustomSlider(
      value: _translatedTextSizeLevel,
      onChanged: (value) {
        int index = _currentRecitorIndex;
        double? fontsize;
        switch (value) {
          case 1:
            fontsize = settings['fontSize'][index]['1'];
          case 2:
            fontsize = settings['fontSize'][index]['2'];
          case 3:
            fontsize = settings['fontSize'][index]['3'];
          case 4:
            fontsize = settings['fontSize'][index]['4'];
        }
        quranCtlr.saveSettings(fontSize: fontsize);
        setState(() => _translatedTextSizeLevel = value);
      },
    );
  }
}
