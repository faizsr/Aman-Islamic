import 'package:aman_mobile/src/core/styles/app_colors.dart';
import 'package:aman_mobile/src/core/utils/constants/app_constants.dart';
import 'package:aman_mobile/src/features/quran/presentation/controllers/quran_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class QuranLayoutCard extends StatelessWidget {
  const QuranLayoutCard({
    super.key,
    this.translation = true,
    this.withTranslation = false,
  });

  final bool translation;
  final bool withTranslation;

  @override
  Widget build(BuildContext context) {
    final quranCtlr = Get.find<QuranController>();

    TextStyle? style1 = Theme.of(context).textTheme.titleLarge?.copyWith(
        color: withTranslation ? AppColors.white : AppColors.lightGreen);
    TextStyle? style2 = Theme.of(context).textTheme.bodyLarge?.copyWith(
        fontFamily: sfPro,
        color: withTranslation ? AppColors.white : AppColors.lightGreen);

    return Expanded(
      child: GestureDetector(
        onTap: () {
          // Update the translation layout setting when tapped
          // quranCtlr.isTranslatedLayout.value = translation;

          // Save the setting to persist
          quranCtlr.saveSettings(translation: translation);
        },
        child: Column(
          children: [
            AnimatedContainer(
              duration: Duration(milliseconds: 300),
              padding: EdgeInsets.fromLTRB(12, 8, 12, 8),
              decoration: BoxDecoration(
                border: Border.all(
                  color: AppColors.darkGreen.withValues(alpha: 0.2),
                ),
                color:
                    withTranslation ? AppColors.green : AppColors.transparent,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Column(
                children: [
                  Align(
                    alignment: Alignment.centerRight,
                    child: Text(
                      translation
                          ? 'بِسْمِ'
                          : 'بِسْمِ اللَّهِ الرَّحْمَٰنِ الرَّحِيمِ',
                      textDirection: TextDirection.rtl,
                      style: style1?.copyWith(height: translation ? null : 1.4),
                    ),
                  ),
                  translation ? vSpace12 : SizedBox.shrink(),
                  translation
                      ? Align(
                          alignment: Alignment.centerLeft,
                          child: Text(
                            'Bismillahi',
                            style: translation ? style2 : style1,
                          ),
                        )
                      : SizedBox(),
                ],
              ),
            ),
            vSpace8,
            Text(
              translation ? 'With Translation' : 'Without Translation',
              style: Theme.of(context).textTheme.bodyMedium,
            ),
          ],
        ),
      ),
    );
  }
}
