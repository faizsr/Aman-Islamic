import 'package:aman_mobile/src/features/qibla_finder/domain/repositories/qibla_repository.dart';

class GetQiblaDirectionUsecase {
  final QiblaRepository qiblaRepository;

  GetQiblaDirectionUsecase({required this.qiblaRepository});

  Future<double?> call(double longitude, double latitude) async {
    return await qiblaRepository.getQibla(longitude, latitude);
  }
}
