import 'package:aman_mobile/src/features/auth/domain/repositories/auth_repository.dart';

class SaveRefreshTokenUsecase {
  final AuthRepository authRepository;

  SaveRefreshTokenUsecase({required this.authRepository});

  Future<void> call(String refreshToken) async {
    await authRepository.saveRefreshToken(refreshToken);
  }
}
