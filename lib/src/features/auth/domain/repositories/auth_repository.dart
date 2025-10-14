import 'package:aman_mobile/src/features/auth/data/models/user_model.dart';

abstract class AuthRepository {
  Future<AuthResponseModel> signUp({required UserModel user});
  Future<AuthResponseModel> verfiyOtp({
    required UserModel user,
    required String type,
  });
  Future<AuthResponseModel> resendOtp({required UserModel user});
  Future<AuthResponseModel> emailLogin({required UserModel user});
  Future<AuthResponseModel> phoneLogin({required UserModel user});
  Future<AuthResponseModel> googleLogin();
  Future<AuthResponseModel> forgetPassword({required UserModel user});
  Future<AuthResponseModel> resetPassword({required UserModel user});
  Future<void> logOut();
  Future<void> saveSignedInStatus(bool status);
  Future<void> saveRefreshToken(String refreshToken);
  Future<void> saveAccessToken(String token);
  Future<bool> getSignedInStatus();

  Future<UserModel?> fetchCurrentUser();
}
