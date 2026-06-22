import 'package:aman_mobile/src/features/home/data/models/location_model.dart';
import 'package:aman_mobile/src/features/masjid_locator/data/models/mosque_model.dart';

abstract class LocationRemoteDataSource {
  Future<LocationModel?> getLocation(double longitude, double latitude);
  Future<List<LocationModel>?> searchLocation(
    String query, [
    double? latitude,
    double? longitude,
  ]);
  Future<String?> getTimezone(double longitude, double latitude);
  Future<MosqueModel?> fetchNearestMosque(double longitude, double latitude);
}
