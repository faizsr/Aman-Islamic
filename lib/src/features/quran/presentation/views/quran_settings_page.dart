import 'package:aman_mobile/src/core/common/custom_appbar.dart';
import 'package:aman_mobile/src/core/common/k_icon_button.dart';
import 'package:aman_mobile/src/core/router/app_router_constants.dart';
import 'package:aman_mobile/src/core/styles/app_colors.dart';
import 'package:aman_mobile/src/core/utils/constants/app_constants.dart';
import 'package:aman_mobile/src/core/utils/constants/app_icons.dart';
import 'package:aman_mobile/src/features/quran/data/data_sources/utils/quran_meta_data.dart';
import 'package:aman_mobile/src/features/quran/presentation/controllers/quran_controller.dart';
import 'package:aman_mobile/src/features/quran/presentation/widgets/audio_recitors_widget.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconify_flutter/iconify_flutter.dart';

class QuranSettingsPage extends StatefulWidget {
  const QuranSettingsPage({super.key});

  @override
  State<QuranSettingsPage> createState() => _QuranSettingsPageState();
}

class _QuranSettingsPageState extends State<QuranSettingsPage> {
  double value = 14;
  final quranCtlr = Get.find<QuranController>();

  @override
  void initState() {
    quranCtlr.fetchSavedRecitors();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppbar(
        title: 'Quran Settings',
        borderLight: true,
        centerTitle: true,
        bgColor: Theme.of(context).primaryColor,
      ),
      body: ListView(
        children: [
          buildListTile(
            context: context,
            title: 'QURAN LAYOUT',
            onTap: () {
              Get.toNamed(AppRouterConstants.quranLayoutEditor);
            },
          ),
          Get.isDarkMode ? dHSeperator : lHSeperator,
          buildListTile(
            context: context,
            title: 'FONT SIZE',
            onTap: () {
              quranCtlr.fetchSurahByNumber(1);
              Get.toNamed(AppRouterConstants.quranFontsizeEditor);
            },
          ),
          Get.isDarkMode ? dHSeperator : lHSeperator,
          buildListTile(
            context: context,
            title: 'AUDIO RECITORS',
            onTap: () {
              showModalBottomSheet(
                context: context,
                backgroundColor: Theme.of(context).primaryColor,
                shape: const RoundedRectangleBorder(),
                builder: (context) => const AudioRecitorsWidget(),
              );
            },
          ),
          Get.isDarkMode ? dHSeperator : lHSeperator,
          vSpace4,
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                buildTitle('TRANSLATION', context),
                vSpace12,
                buildTranslationsList(),
              ],
            ),
          ),
          Get.isDarkMode ? dHSeperator : lHSeperator,
          vSpace4,
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                buildTitle('TRANSLITERATION', context),
                vSpace12,
                buildTransliteraionsList(),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget buildListTile({
    required BuildContext context,
    required String title,
    void Function()? onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        color: AppColors.transparent,
        padding: const EdgeInsets.all(16),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            buildTitle(title, context),
            Iconify(
              AppIcons.arrowRightIos,
              color: Theme.of(context).appBarTheme.foregroundColor,
            ),
          ],
        ),
      ),
    );
  }

  Widget buildTranslationsList() {
    return Container(
      padding: EdgeInsets.fromLTRB(8, 0, 4, 0),
      decoration: BoxDecoration(
        border: Border.all(
          color: Theme.of(context).colorScheme.outline,
        ),
        borderRadius: BorderRadius.circular(12),
      ),
      child: ListView.builder(
        itemCount: 6,
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        itemBuilder: (context, index) {
          var data = QuranData.settingsData;
          return buildLangTile(
            lang: data['code']![index],
            recitor: data['recitor']![index],
            flag: data['flag']![index],
            country: data['country']![index],
            fontsize: data['fontSize']![index]['1'],
            textDir: data['textDirection']![index],
          );
        },
      ),
    );
  }

  Widget buildTransliteraionsList() {
    return Container(
      padding: EdgeInsets.fromLTRB(8, 0, 4, 0),
      decoration: BoxDecoration(
        border: Border.all(
          color: Theme.of(context).colorScheme.outline,
        ),
        borderRadius: BorderRadius.circular(12),
      ),
      child: buildLangTile(
        lang: 'en',
        recitor: 'en.uthmani',
        flag: '🇺🇸',
        country: 'English',
        fontsize: 16.0,
        textDir: 'ltr',
        isCheck: true,
      ),
    );
  }

  Obx buildLangTile({
    required String lang,
    required String recitor,
    required String flag,
    required String country,
    required double fontsize,
    required String textDir,
    bool isCheck = false,
  }) {
    return Obx(() {
      List<String> savedRecitors = quranCtlr.quranRecitorList;
      String selectedRecitor = quranCtlr.quranSettings.value.textRecitor;
      return GestureDetector(
        onTap: savedRecitors.contains(recitor)
            ? () => quranCtlr.selectTranslation(recitor, fontsize, textDir)
            : null,
        child: Container(
          color: AppColors.transparent,
          child: Padding(
            padding: const EdgeInsets.fromLTRB(4, 6, 0, 6),
            child: Row(
              spacing: 12,
              children: [
                Text(flag, style: TextStyle(fontSize: 20)),
                Text(country),
                Spacer(),
                if (!isCheck && !savedRecitors.contains(recitor))
                  KIconButton(
                    icon: AppIcons.download,
                    color: Theme.of(context).textTheme.bodyLarge!.color,
                    isLoading: quranCtlr.downloadingRecitor.contains(recitor),
                    onPressed: () {
                      quranCtlr.downloadTranslation(recitor);
                    },
                  ),
                if (isCheck || selectedRecitor == recitor)
                  KIconButton(
                    icon: AppIcons.check,
                    color: Theme.of(context).textTheme.bodyLarge!.color,
                  ),
                if (!isCheck &&
                    savedRecitors.contains(recitor) &&
                    selectedRecitor != recitor)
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
      style: Theme.of(context).textTheme.labelSmall?.copyWith(
            fontFamily: sfPro,
          ),
    );
  }
}
