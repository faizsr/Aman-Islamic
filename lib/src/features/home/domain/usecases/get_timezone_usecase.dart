import 'package:aman_mobile/src/features/home/domain/repositories/location_repository.dart';

class GetTimezoneUsecase {
  final LocationRepository locationRepository;

  GetTimezoneUsecase({required this.locationRepository});

  Future<String?> call(double longitude, double latitude) async {
    return await locationRepository.getTimezone(longitude, latitude);
  }
}
