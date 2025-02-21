import 'package:aman_mobile/src/features/auth/data/models/user_model.dart';
import 'package:aman_mobile/src/features/auth/domain/repositories/auth_repository.dart';

class SignInWithEmailUsecase {
  final AuthRepository authRepository;

  SignInWithEmailUsecase({required this.authRepository});

  Future<AuthResponseModel> call(UserModel user) async {
    return await authRepository.emailLogin(user: user);
  }
}
