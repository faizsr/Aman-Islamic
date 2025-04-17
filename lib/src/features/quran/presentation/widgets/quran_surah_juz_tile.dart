import 'package:aman_mobile/src/core/router/app_router_constants.dart';
import 'package:aman_mobile/src/core/utils/constants/app_assets.dart';
import 'package:aman_mobile/src/core/utils/constants/app_constants.dart';
import 'package:aman_mobile/src/core/utils/constants/app_icons.dart';
import 'package:aman_mobile/src/features/quran/data/models/juz_model.dart';
import 'package:aman_mobile/src/features/quran/data/models/surah_model.dart';
import 'package:aman_mobile/src/features/quran/presentation/controllers/audio_controller.dart';
import 'package:aman_mobile/src/features/quran/presentation/controllers/quran_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconify_flutter/iconify_flutter.dart';

class SurahJuzTile extends StatefulWidget {
  final int count;
  final JuzModel? juz;
  final SurahModel? surah;

  const SurahJuzTile({
    super.key,
    required this.count,
    this.juz,
    this.surah,
  });

  @override
  State<SurahJuzTile> createState() => _SurahJuzTileState();
}

class _SurahJuzTileState extends State<SurahJuzTile> {
  final quranCtlr = Get.find<QuranController>();
  final audioCtlr = Get.find<AudioController>();

  @override
  Widget build(BuildContext context) {
    bool isJuz = widget.juz != null;

    return GestureDetector(
      onTap: () async {
        if (widget.juz != null) {
          quranCtlr.fetchJuzByNumber(widget.count - 1);
          audioCtlr.createPlayList(
            audioJuzSurahs: quranCtlr.audioJuzSurahs,
          );
        } else {
          quranCtlr.fetchSurahByNumber(widget.count);
          audioCtlr.createPlayList(
            audioSurah: quranCtlr.audioSurah.value,
          );
        }
        Get.toNamed(AppRouterConstants.quranSurah);
      },
      child: Container(
        padding: const EdgeInsets.fromLTRB(0, 14, 2, 14),
        color: Theme.of(context).primaryColor,
        child: Row(
          children: [
            Stack(
              alignment: Alignment.center,
              children: [
                SizedBox(
                  width: 45,
                  height: 45,
                  child: Image.asset(
                    AppAssets.quranNumCount,
                    color: Theme.of(context).textTheme.labelLarge!.color,
                  ),
                ),
                Text(
                  '${widget.count}',
                  style: Theme.of(context).textTheme.bodySmall,
                ),
              ],
            ),
            hSpace8,
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  isJuz ? 'Juz ${widget.count}' : widget.surah!.enName,
                  style: Theme.of(context)
                      .textTheme
                      .labelLarge
                      ?.copyWith(fontFamily: sfPro),
                ),
                vSpace2,
                Text(
                  isJuz
                      ? '${widget.juz!.surahEnName} ${widget.juz!.surah}:${widget.juz!.ayah}'
                      : '${widget.surah!.numberOfAyahs} - Ayahs',
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        fontFamily: sfPro,
                        color: Theme.of(context)
                            .textTheme
                            .bodySmall!
                            .color!
                            .withValues(alpha: 0.7),
                      ),
                ),
              ],
            ),
            const Spacer(),
            if (!isJuz) Text(widget.surah!.arName),
            if (isJuz)
              Iconify(
                AppIcons.arrowRightIos,
                color: Theme.of(context).appBarTheme.foregroundColor,
              ),
          ],
        ),
      ),
    );
  }
}
