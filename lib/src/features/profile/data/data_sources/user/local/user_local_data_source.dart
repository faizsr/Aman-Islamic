abstract class UserLocalDataSource {
  Future<void> saveAppTheme(String theme);
  Future<String> getAppTheme();
}
