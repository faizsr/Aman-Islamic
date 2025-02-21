import 'package:aman_mobile/src/features/auth/domain/repositories/auth_repository.dart';

class LogOutUsecase {
  final AuthRepository authRepository;

  LogOutUsecase({required this.authRepository});

  Future<void> call() async {
    return await authRepository.logOut();
  }
}
