import 'package:aman_mobile/src/features/masjid_locator/domain/repositories/mosque_repository.dart';

class FetchRoadDistanceUsecase {
  final MosqueRepository mosqueRepository;

  FetchRoadDistanceUsecase({required this.mosqueRepository});

  Future<String> call(
    double lat1,
    double lon1,
    double lat2,
    double lon2,
  ) async {
    return await mosqueRepository.fetchRoadDistance(lat1, lon1, lat2, lon2);
  }
}
