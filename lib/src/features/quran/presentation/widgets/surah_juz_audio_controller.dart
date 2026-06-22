import 'dart:developer';

import 'package:aman_mobile/src/core/common/k_icon_button.dart';
import 'package:aman_mobile/src/core/styles/app_colors.dart';
import 'package:aman_mobile/src/core/styles/app_textstyles.dart';
import 'package:aman_mobile/src/core/utils/constants/app_constants.dart';
import 'package:aman_mobile/src/core/utils/constants/app_icons.dart';
import 'package:aman_mobile/src/features/quran/presentation/controllers/audio_controller.dart';
import 'package:aman_mobile/src/features/quran/presentation/controllers/quran_controller.dart';
import 'package:aman_mobile/src/features/quran/presentation/widgets/audio_recitors_widget.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class SurahJuzAudioController extends StatefulWidget {
  const SurahJuzAudioController({super.key});

  @override
  State<SurahJuzAudioController> createState() =>
      _SurahJuzAudioControllerState();
}

class _SurahJuzAudioControllerState extends State<SurahJuzAudioController> {
  final quranCtlr = Get.find<QuranController>();
  final audioCtlr = Get.find<AudioController>();

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      int currentPosition = audioCtlr.currentPosition.value;
      final currentAyahText =
          audioCtlr.player.sequenceState.currentSource?.tag[0];
      final currentAyah = audioCtlr.player.sequenceState.currentSource?.tag[1];
      final isPlaying = audioCtlr.isPlaying.value;
      String icon = isPlaying ? AppIcons.pause : AppIcons.play;

      return Container(
        padding: const EdgeInsets.fromLTRB(0, 16, 0, 16),
        decoration: BoxDecoration(
          border: Border(
            top: BorderSide(color: Theme.of(context).colorScheme.outline),
          ),
        ),
        child: IntrinsicHeight(
          child: Row(
            children: [
              Container(
                width: 65,
                alignment: Alignment.center,
                // child: Text(
                //   '1.0x',
                //   style: Theme.of(context).textTheme.titleMedium,
                // ),
              ),
              const Spacer(),
              Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Row(
                    children: [
                      KIconButton(
                        icon: AppIcons.backward,
                        color: Theme.of(context).textTheme.labelLarge!.color,
                        onPressed: () {
                          log('Current Position: $currentPosition');
                          if (currentPosition == -1) {
                            audioCtlr.playAudio(
                              currentAyahText,
                              currentAyah,
                              currentPosition,
                              true,
                            );
                          }
                          audioCtlr.playPreviousAudio();
                        },
                      ),
                      hSpace12,
                      KIconButton(
                        gradient: true,
                        iconSize: 18,
                        icon: icon,
                        color: AppColors.white,
                        onPressed: () {
                          log('Current Position: $currentPosition');
                          audioCtlr.playAudio(
                            currentAyahText,
                            currentAyah,
                            currentPosition,
                            true,
                          );
                        },
                      ),
                      hSpace12,
                      KIconButton(
                        icon: AppIcons.forward,
                        color: Theme.of(context).textTheme.labelLarge!.color,
                        onPressed: () {
                          log('Current Position: $currentPosition');
                          if (currentPosition == -1) {
                            audioCtlr.playAudio(
                              currentAyahText,
                              currentAyah,
                              currentPosition,
                              true,
                            );
                          }
                          audioCtlr.playNextAudio();
                        },
                      ),
                    ],
                  ),
                  vSpace8,
                  Text(
                    quranCtlr.selectedAudioRecitorName.value,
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
                      backgroundColor: Theme.of(context).primaryColor,
                      shape: const RoundedRectangleBorder(),
                      builder: (context) => const AudioRecitorsWidget(),
                    );
                  },
                  icon: AppIcons.audio,
                  color: Theme.of(context).textTheme.labelLarge!.color,
                ),
              ),
            ],
          ),
        ),
      );
    });
  }
}
