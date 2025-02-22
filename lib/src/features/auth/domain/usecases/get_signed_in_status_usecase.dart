import 'package:aman_mobile/src/features/auth/domain/repositories/auth_repository.dart';

class GetSignedInStatusUsecase {
  final AuthRepository authRepository;

  GetSignedInStatusUsecase({required this.authRepository});

  Future<bool> call() async {
    return await authRepository.getSignedInStatus();
  }
}
