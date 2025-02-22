import 'package:aman_mobile/src/features/auth/domain/repositories/auth_repository.dart';

class SaveAccessTokenUsecase {
  final AuthRepository authRepository;

  SaveAccessTokenUsecase({required this.authRepository});

  Future<void> call(String token) async {
    await authRepository.saveAccessToken(token);
  }
}
