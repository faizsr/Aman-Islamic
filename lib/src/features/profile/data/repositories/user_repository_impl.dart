import 'package:aman_mobile/src/features/profile/data/data_sources/user/user_remote_data_source.dart';
import 'package:aman_mobile/src/features/profile/data/models/reward_model.dart';
import 'package:aman_mobile/src/features/profile/domain/repositories/user_repository.dart';

class UserRepositoryImpl implements UserRepository {
  final UserRemoteDataSource userRemoteDataSource;

  UserRepositoryImpl({required this.userRemoteDataSource});

  @override
  Future<RewardModel?> fetchRewards() async {
    return await userRemoteDataSource.fetchRewards();
  }
}
