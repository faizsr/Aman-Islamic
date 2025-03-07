import 'package:aman_mobile/src/features/quran/domain/repositories/quran_repository.dart';

class SaveQuranSettingsUsecase {
  final QuranRepository quranRepository;

  SaveQuranSettingsUsecase({required this.quranRepository});

  Future<void> call(bool translation, String lang, String textRecitor,
      String audioRecitor, double fontSize, String textDir) async {
    quranRepository.saveSettings(
      lang: lang,
      textDir: textDir,
      fontSize: fontSize,
      translation: translation,
      textRecitor: textRecitor,
      audioRecitor: audioRecitor,
    );
  }
}
