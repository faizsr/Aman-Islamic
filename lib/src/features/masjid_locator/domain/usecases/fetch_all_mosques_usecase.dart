import 'package:aman_mobile/src/features/masjid_locator/data/models/mosque_model.dart';
import 'package:aman_mobile/src/features/masjid_locator/domain/repositories/mosque_repository.dart';

class FetchAllMosquesUsecase {
  final MosqueRepository mosqueRepository;

  FetchAllMosquesUsecase({required this.mosqueRepository});

  Future<List<MosqueModel>> call(double longitude, double latitude) async {
    return await mosqueRepository.fetchAllMosques(longitude, latitude);
  }
}
