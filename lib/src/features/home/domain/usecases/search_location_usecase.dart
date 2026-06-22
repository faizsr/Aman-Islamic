import 'package:aman_mobile/src/features/home/data/models/location_model.dart';
import 'package:aman_mobile/src/features/home/domain/repositories/location_repository.dart';

class SearchLocationUsecase {
  final LocationRepository locationRepository;

  SearchLocationUsecase({required this.locationRepository});

  Future<List<LocationModel>?> call(
    String query, [
    double? latitude,
    double? longitude,
  ]) async {
    return await locationRepository.searchLocation(query, latitude, longitude);
  }
}
