import 'package:aman_mobile/src/features/masjid_locator/data/data_sources/remote/mosques_remote_data_source.dart';
import 'package:aman_mobile/src/features/masjid_locator/data/models/mosque_model.dart';
import 'package:aman_mobile/src/features/masjid_locator/domain/repositories/mosque_repository.dart';

class MosqueRepositoryImpl implements MosqueRepository {
  final MosquesRemoteDataSource mosquesRemoteDataSource;

  MosqueRepositoryImpl({required this.mosquesRemoteDataSource});

  @override
  Future<List<MosqueModel>> fetchAllMosques(
    double longitude,
    double latitude,
  ) async {
    return await mosquesRemoteDataSource.fetchAllMosques(longitude, latitude);
  }

  @override
  Future<String> fetchRoadDistance(
    double lat1,
    double lon1,
    double lat2,
    double lon2,
  ) async {
    return await mosquesRemoteDataSource.fetchRoadDistance(
      lat1,
      lon1,
      lat2,
      lon2,
    );
  }
}
