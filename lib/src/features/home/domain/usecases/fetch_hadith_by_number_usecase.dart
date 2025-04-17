import 'package:aman_mobile/src/features/hadith/data/models/hadith_model.dart';
import 'package:aman_mobile/src/features/hadith/domain/repositories/hadith_repository.dart';

class FetchHadithByNumberUsecase {
  final HadithRepository hadithRepository;

  FetchHadithByNumberUsecase({required this.hadithRepository});

  Future<HadithModel?> call(int number) async {
    return hadithRepository.fetchHadithByNumber(number);
  }
}
