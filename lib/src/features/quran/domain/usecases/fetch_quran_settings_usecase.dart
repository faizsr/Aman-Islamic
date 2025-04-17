import 'package:aman_mobile/src/features/quran/data/models/quran_settings_model.dart';
import 'package:aman_mobile/src/features/quran/domain/repositories/quran_repository.dart';

class FetchQuranSettingsUsecase {
  final QuranRepository quranRepository;

  FetchQuranSettingsUsecase({required this.quranRepository});

  Future<QuranSettings?> call() async {
    return await quranRepository.getSavedSettings();
  }
}
