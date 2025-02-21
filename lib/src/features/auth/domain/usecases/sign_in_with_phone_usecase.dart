import 'package:aman_mobile/src/features/auth/data/models/user_model.dart';
import 'package:aman_mobile/src/features/auth/domain/repositories/auth_repository.dart';

class SignInWithPhoneUsecase {
  final AuthRepository authRepository;

  SignInWithPhoneUsecase({required this.authRepository});

  Future<AuthResponseModel> call(UserModel user) async {
    return await authRepository.phoneLogin(user: user);
  }
}
