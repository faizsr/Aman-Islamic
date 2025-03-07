import 'package:aman_mobile/src/core/common/custom_appbar.dart';
import 'package:aman_mobile/src/core/common/k_icon_button.dart';
import 'package:aman_mobile/src/core/styles/app_colors.dart';
import 'package:aman_mobile/src/core/utils/constants/app_constants.dart';
import 'package:aman_mobile/src/core/utils/constants/app_icons.dart';
import 'package:aman_mobile/src/features/quran/data/data_sources/utils/quran_meta_data.dart';
import 'package:aman_mobile/src/features/quran/presentation/controllers/quran_controller.dart';
import 'package:aman_mobile/src/features/quran/presentation/widgets/quran_layout_card.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class QuranSettingsPage extends StatefulWidget {
  const QuranSettingsPage({super.key});

  @override
  State<QuranSettingsPage> createState() => _QuranSettingsPageState();
}

class _QuranSettingsPageState extends State<QuranSettingsPage> {
  final quranCtlr = Get.find<QuranController>();

  @override
  void initState() {
    quranCtlr.fetchSavedLangs();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppbar(
        title: 'Quran Settings',
        bgColor: AppColors.white,
        borderLight: true,
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            buildTitle('LAYOUT', context),
            vSpace8,
            buildLayoutSelectionTile(),
            vSpace20,
            separator3,
            vSpace20,
            buildTitle('TRANSLATION', context),
            vSpace8,
            buildTranslationsList()
          ],
        ),
      ),
    );
  }

  Widget buildLayoutSelectionTile() {
    return Obx(() {
      final translation = quranCtlr.isTranslatedLayout.value;
      return Row(
        children: [
          QuranLayoutCard(
            translation: true,
            withTranslation: translation,
          ),
          hSpace12,
          QuranLayoutCard(
            translation: false,
            withTranslation: !translation,
          ),
        ],
      );
    });
  }

  Expanded buildTranslationsList() {
    return Expanded(
      child: ListView.builder(
        itemCount: 6,
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        itemBuilder: (context, index) {
          var data = QuranData.settingsData;
          String flag = data['flag']![index];
          String country = data['country']![index];
          String lang = data['code']![index];
          String recitor = data['recitor']![index];
          double fontSize = data['fontSize']![index];
          String textDir = data['textDirection']![index];
          return buildLangTile(lang, recitor, flag, country, fontSize, textDir);
        },
      ),
    );
  }

  Obx buildLangTile(
    String lang,
    String recitor,
    String flag,
    String country,
    double fontsize,
    String textDir,
  ) {
    return Obx(() {
      List<String> savedLangs = quranCtlr.quranLangList;
      String selectedLang = quranCtlr.selectedLang.value;
      return GestureDetector(
        onTap: savedLangs.contains(lang)
            ? () =>
                quranCtlr.selectTranslation(lang, recitor, fontsize, textDir)
            : null,
        child: Container(
          color: AppColors.transparent,
          child: Padding(
            padding: const EdgeInsets.fromLTRB(4, 6, 0, 6),
            child: Row(
              spacing: 12,
              children: [
                Text(flag, style: TextStyle(fontSize: 24)),
                Text(country),
                Spacer(),
                if (!savedLangs.contains(lang))
                  KIconButton(
                    icon: AppIcons.download,
                    isLoading: quranCtlr.downloadingLang.contains(lang),
                    onPressed: () {
                      quranCtlr.downloadTranslation(lang, recitor);
                    },
                  ),
                if (selectedLang == lang) KIconButton(icon: AppIcons.check),
                if (savedLangs.contains(lang) && selectedLang != lang)
                  KIconButton(icon: ''),
              ],
            ),
          ),
        ),
      );
    });
  }

  Text buildTitle(String text, BuildContext context) {
    return Text(
      text,
      style:
          Theme.of(context).textTheme.labelSmall?.copyWith(fontFamily: sfPro),
    );
  }
}
