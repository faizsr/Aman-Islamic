import 'package:aman_mobile/src/core/common/k_icon_button.dart';
import 'package:aman_mobile/src/core/styles/app_colors.dart';
import 'package:aman_mobile/src/core/styles/app_textstyles.dart';
import 'package:aman_mobile/src/core/utils/constants/app_constants.dart';
import 'package:aman_mobile/src/core/utils/constants/app_icons.dart';
import 'package:aman_mobile/src/features/quran/presentation/widgets/audio_recitors_widget.dart';
import 'package:flutter/material.dart';

class SurahJuzAudioControlWidget extends StatelessWidget {
  const SurahJuzAudioControlWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(0, 16, 0, 16),
      decoration: BoxDecoration(
        border: Border(
          top: BorderSide(color: AppColors.darkGreen.withValues(alpha: 0.4)),
        ),
      ),
      child: IntrinsicHeight(
        child: Row(
          children: [
            Container(
              width: 65,
              alignment: Alignment.center,
              child: Text(
                '1.0x',
                style: Theme.of(context).textTheme.titleMedium,
              ),
            ),
            const Spacer(),
            Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Row(
                  children: [
                    KIconButton(
                      onPressed: () {},
                      icon: AppIcons.backward,
                      color: Colors.black,
                    ),
                    hSpace12,
                    KIconButton(
                      gradient: true,
                      iconSize: 18,
                      icon: AppIcons.play,
                    ),
                    hSpace12,
                    KIconButton(
                      onPressed: () {},
                      icon: AppIcons.forward,
                      color: Colors.black,
                    ),
                  ],
                ),
                vSpace8,
                Text(
                  'Abdul Rahman As Sudais',
                  style: AppTextstyles.extraSmall,
                ),
              ],
            ),
            const Spacer(),
            Container(
              width: 65,
              alignment: Alignment.center,
              child: KIconButton(
                onPressed: () {
                  showModalBottomSheet(
                    context: context,
                    backgroundColor: AppColors.lightGreen,
                    shape: const RoundedRectangleBorder(),
                    builder: (context) => const AudioRecitorsWidget(),
                  );
                },
                icon: AppIcons.audio,
                color: Colors.black,
              ),
            )
          ],
        ),
      ),
    );
  }
}
