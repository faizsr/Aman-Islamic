import 'package:aman_mobile/src/features/auth/data/models/user_model.dart';
import 'package:aman_mobile/src/features/auth/domain/repositories/auth_repository.dart';

class VerifyOtpUsecase {
  final AuthRepository authRepository;

  VerifyOtpUsecase({required this.authRepository});

  Future<AuthResponseModel> call(UserModel user, String type) async {
    return await authRepository.verfiyOtp(user: user, type: type);
  }
}
