import 'package:aman_mobile/src/features/home/data/data_sources/local/location/location_local_data_source.dart';
import 'package:aman_mobile/src/features/home/data/data_sources/remote/location/location_remote_data_source.dart';
import 'package:aman_mobile/src/features/home/data/models/location_model.dart';
import 'package:aman_mobile/src/features/home/domain/repositories/location_repository.dart';
import 'package:aman_mobile/src/features/masjid_locator/data/models/mosque_model.dart';

class LocationRepositoryImpl implements LocationRepository {
  final LocationLocalDataSource locationLocalDataSource;
  final LocationRemoteDataSource locationRemoteDataSource;

  LocationRepositoryImpl({
    required this.locationLocalDataSource,
    required this.locationRemoteDataSource,
  });

  @override
  Future<LocationModel?> getLocation({double? lon, double? lat}) async {
    if (lon != null && lat != null) {
      final location = await locationRemoteDataSource.getLocation(lon, lat);
      return location;
    }
    final localLocation = await locationLocalDataSource.getLocation();
    return localLocation;
  }

  @override
  Future<void> saveLocation(double longitude, double latitude) async {
    final location = await locationRemoteDataSource.getLocation(
      longitude,
      latitude,
    );

    if (location != null) {
      await locationLocalDataSource.saveLocation(location);
    }
  }

  @override
  Future<List<LocationModel>?> searchLocation(
    String query, [
    double? latitude,
    double? longitude,
  ]) async {
    final searchResult = await locationRemoteDataSource.searchLocation(
      query,
      latitude,
      longitude,
    );
    return searchResult;
  }

  @override
  Future<String?> getTimezone(double longitude, double latitude) async {
    return await locationRemoteDataSource.getTimezone(longitude, latitude);
  }

  @override
  Future<MosqueModel?> fetchNearestMosque(
    double longitude,
    double latitude,
  ) async {
    return await locationRemoteDataSource.fetchNearestMosque(
      longitude,
      latitude,
    );
  }
}
