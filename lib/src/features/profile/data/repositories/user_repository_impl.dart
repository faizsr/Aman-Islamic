import 'package:aman_mobile/src/features/profile/data/data_sources/user/local/user_local_data_source.dart';
import 'package:aman_mobile/src/features/profile/data/data_sources/user/remote/user_remote_data_source.dart';
import 'package:aman_mobile/src/features/profile/data/models/reward_model.dart';
import 'package:aman_mobile/src/features/profile/domain/repositories/user_repository.dart';

class UserRepositoryImpl implements UserRepository {
  final UserRemoteDataSource userRemoteDataSource;
  final UserLocalDataSource userLocalDataSource;

  UserRepositoryImpl({
    required this.userRemoteDataSource,
    required this.userLocalDataSource,
  });

  @override
  Future<RewardModel?> fetchRewards() async {
    return await userRemoteDataSource.fetchRewards();
  }

  @override
  Future<String> getAppTheme() async {
    return await userLocalDataSource.getAppTheme();
  }

  @override
  Future<void> saveAppTheme(String theme) async {
    return await userLocalDataSource.saveAppTheme(theme);
  }
}
