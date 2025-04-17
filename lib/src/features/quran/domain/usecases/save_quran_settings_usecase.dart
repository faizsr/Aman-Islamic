import 'package:aman_mobile/src/features/quran/data/models/quran_settings_model.dart';
import 'package:aman_mobile/src/features/quran/domain/repositories/quran_repository.dart';

class SaveQuranSettingsUsecase {
  final QuranRepository quranRepository;

  SaveQuranSettingsUsecase({required this.quranRepository});

  Future<void> call(QuranSettings quranSettings) async {
    quranRepository.saveSettings(quranSettings: quranSettings);
  }
}
