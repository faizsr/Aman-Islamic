import 'package:aman_mobile/src/features/quran/domain/repositories/quran_repository.dart';

class FetchQuranSettingsUsecase {
  final QuranRepository quranRepository;

  FetchQuranSettingsUsecase({required this.quranRepository});

  Future<dynamic> call() async {
    return await quranRepository.getSavedSettings();
  }
}
