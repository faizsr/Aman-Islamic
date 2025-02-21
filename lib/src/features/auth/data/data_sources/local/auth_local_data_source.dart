abstract class AuthLocalDataSource {
  Future<void> saveLoggedStatus(bool status);
  Future<bool> getLoggedStatus();
  Future<void> saveUserToken(String token);
  Future<String> getUserToken();
  Future<void> saveUserRefreshToken(String refreshToken);
  Future<String> getUserRefreshToken();
}
