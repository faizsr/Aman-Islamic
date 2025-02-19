import 'package:aman_mobile/src/features/home/data/data_sources/remote/qibla/qibla_remote_data_source.dart';
import 'package:aman_mobile/src/features/home/domain/repositories/qibla_repository.dart';

class QiblaRepositoryImpl implements QiblaRepository {
  final QiblaRemoteDataSource qiblaRemoteDataSource;

  QiblaRepositoryImpl({required this.qiblaRemoteDataSource});

  @override
  Future<double?> getQibla(double longitude, double latitude) async {
    return await qiblaRemoteDataSource.getQibla(longitude, latitude);
  }
}
