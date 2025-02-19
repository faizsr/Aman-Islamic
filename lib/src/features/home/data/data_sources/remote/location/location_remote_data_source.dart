import 'package:aman_mobile/src/features/home/data/models/location_model.dart';

abstract class LocationRemoteDataSource {
  Future<LocationModel?> getLocation(double longitude, double latitude);
}
