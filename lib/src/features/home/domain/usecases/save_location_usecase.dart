import 'package:aman_mobile/src/features/home/domain/repositories/location_repository.dart';

class SaveLocationUsecase {
  final LocationRepository locationRepository;

  SaveLocationUsecase({required this.locationRepository});

  Future<void> call(double longitude, double latitude) async {
    return await locationRepository.saveLocation(longitude, latitude);
  }
}
