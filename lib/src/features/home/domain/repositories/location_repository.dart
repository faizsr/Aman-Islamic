import 'package:aman_mobile/src/features/home/data/models/location_model.dart';

abstract class LocationRepository {
  Future<LocationModel?> getLocation();
  Future<void> saveLocation(double longitude, double latitude);
}
