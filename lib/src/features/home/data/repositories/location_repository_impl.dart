import 'package:aman_mobile/src/features/home/data/data_sources/local/location/location_local_data_source.dart';
import 'package:aman_mobile/src/features/home/data/data_sources/remote/location/location_remote_data_source.dart';
import 'package:aman_mobile/src/features/home/data/models/location_model.dart';
import 'package:aman_mobile/src/features/home/domain/repositories/location_repository.dart';

class LocationRepositoryImpl implements LocationRepository {
  final LocationLocalDataSource locationLocalDataSource;
  final LocationRemoteDataSource locationRemoteDataSource;

  LocationRepositoryImpl({
    required this.locationLocalDataSource,
    required this.locationRemoteDataSource,
  });

  @override
  Future<LocationModel?> getLocation() async {
    final localLocation = await locationLocalDataSource.getLocation();
    return localLocation;
  }

  @override
  Future<void> saveLocation(double longitude, double latitude) async {
    final location =
        await locationRemoteDataSource.getLocation(longitude, latitude);

    if (location != null) {
      await locationLocalDataSource.saveLocation(location);
    }
  }
}
