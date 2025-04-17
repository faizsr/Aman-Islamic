import 'package:aman_mobile/src/features/home/domain/repositories/location_repository.dart';
import 'package:aman_mobile/src/features/masjid_locator/data/models/mosque_model.dart';

class FetchNearestMosqueUsecase {
  final LocationRepository locationRepository;

  FetchNearestMosqueUsecase({required this.locationRepository});

  Future<MosqueModel?> call(double longitude, double latitude) async {
    return await locationRepository.fetchNearestMosque(longitude, latitude);
  }
}
