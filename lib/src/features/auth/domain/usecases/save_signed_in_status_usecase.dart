import 'package:aman_mobile/src/features/auth/domain/repositories/auth_repository.dart';

class SaveSignedInStatusUsecase {
  final AuthRepository authRepository;

  SaveSignedInStatusUsecase({required this.authRepository});

  Future<void> call(bool status) async {
    await authRepository.saveSignedInStatus(status);
  }
}
