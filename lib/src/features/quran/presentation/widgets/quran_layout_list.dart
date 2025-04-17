import 'package:aman_mobile/src/core/common/k_radio_list_tile.dart';
import 'package:aman_mobile/src/features/quran/presentation/controllers/quran_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class QuranLayoutList extends StatelessWidget {
  const QuranLayoutList({
    super.key,
    this.translation = true,
  });

  final bool translation;

  @override
  Widget build(BuildContext context) {
    final quranCtlr = Get.find<QuranController>();

    List<String> layouts = [
      'with_translation',
      'with_transliteration',
      'all',
      'without'
    ];
    List<String> layoutTitles = [
      'With Translation',
      'With Transliteration',
      'With Translation & Transliteration',
      'Without Translation & Transliteration'
    ];

    return Padding(
      padding: EdgeInsets.all(16),
      child: Obx(() {
        final translation = quranCtlr.quranSettings.value.layout;
        return Column(
          spacing: 12,
          children: List.generate(
            layouts.length,
            (index) {
              final String title = layoutTitles[index];
              final String layout = layouts[index];
              return KRadioListTile<String>(
                title: title,
                value: layout,
                groupValue: translation,
                border: true,
                onChanged: (val) => quranCtlr.saveSettings(layout: layout),
              );
            },
          ),
        );
      }),
    );
  }
}
