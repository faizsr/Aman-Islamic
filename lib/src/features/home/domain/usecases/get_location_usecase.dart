import 'package:aman_mobile/src/features/home/data/models/location_model.dart';
import 'package:aman_mobile/src/features/home/domain/repositories/location_repository.dart';

class GetLocationUsecase {
  final LocationRepository locationRepository;

  GetLocationUsecase({required this.locationRepository});

  Future<LocationModel?> call() async {
    return await locationRepository.getLocation();
  }
}
