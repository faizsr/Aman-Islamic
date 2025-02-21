import 'package:aman_mobile/src/features/auth/data/models/user_model.dart';
import 'package:aman_mobile/src/features/auth/domain/repositories/auth_repository.dart';

class SignInWithGoogleUsecase {
  final AuthRepository authRepository;

  SignInWithGoogleUsecase({required this.authRepository});

  Future<AuthResponseModel> call() async {
    return await authRepository.googleLogin();
  }
}
