import 'package:aman_mobile/src/features/auth/data/models/user_model.dart';
import 'package:aman_mobile/src/features/auth/domain/repositories/auth_repository.dart';

class FetchCurrentUserUsecase {
  final AuthRepository authRepository;

  FetchCurrentUserUsecase({required this.authRepository});

  Future<UserModel?> call() async {
    return await authRepository.fetchCurrentUser();
  }
}
