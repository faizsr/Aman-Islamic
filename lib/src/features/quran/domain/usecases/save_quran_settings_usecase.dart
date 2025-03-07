import 'package:aman_mobile/src/features/quran/domain/repositories/quran_repository.dart';

class SaveQuranSettingsUsecase {
  final QuranRepository quranRepository;

  SaveQuranSettingsUsecase({required this.quranRepository});

  Future<void> call(bool translation, String lang, String textRecitor,
      String audioRecitor) async {
    quranRepository.saveSettings(
      lang: lang,
      translation: translation,
      textRecitor: textRecitor,
      audioRecitor: audioRecitor,
    );
  }
}
