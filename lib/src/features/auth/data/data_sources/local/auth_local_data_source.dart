abstract class AuthLocalDataSource {
  Future<void> saveSignedInStatus(bool status);
  Future<bool> getSignedInStatus();
  Future<void> saveAccessToken(String token);
  Future<String> getAccessToken();
  Future<void> saveRefreshToken(String refreshToken);
  Future<String> getRefreshToken();
}
