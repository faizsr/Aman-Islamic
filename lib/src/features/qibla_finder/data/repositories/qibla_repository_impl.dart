import 'package:aman_mobile/src/features/qibla_finder/data/data_sources/remote/qibla_remote_data_source.dart';
import 'package:aman_mobile/src/features/qibla_finder/domain/repositories/qibla_repository.dart';

class QiblaRepositoryImpl implements QiblaRepository {
  final QiblaRemoteDataSource qiblaRemoteDataSource;

  QiblaRepositoryImpl({required this.qiblaRemoteDataSource});

  @override
  Future<double?> getQibla(double longitude, double latitude) async {
    return await qiblaRemoteDataSource.getQibla(longitude, latitude);
  }
}
