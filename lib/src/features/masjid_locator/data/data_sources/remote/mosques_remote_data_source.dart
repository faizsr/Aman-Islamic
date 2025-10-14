import 'package:aman_mobile/src/features/masjid_locator/data/models/mosque_model.dart';

abstract class MosquesRemoteDataSource {
  Future<List<MosqueModel>> fetchAllMosques(double longitude, double latitude);
  Future<String> fetchRoadDistance(
    double lat1,
    double lon1,
    double lat2,
    double lon2,
  );
}
