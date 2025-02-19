import 'package:aman_mobile/src/features/home/data/models/location_model.dart';

abstract class LocationLocalDataSource {
  Future<void> saveLocation(LocationModel location);
  Future<LocationModel?> getLocation();
}
