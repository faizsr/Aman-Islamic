import 'package:aman_mobile/src/features/auth/data/data_sources/local/auth_local_data_source.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AuthLocalDataSourceImpl implements AuthLocalDataSource {
  @override
  Future<void> saveLoggedStatus(bool status) async {
    SharedPreferences sf = await SharedPreferences.getInstance();
    sf.setBool('IS_LOGGED', status);
  }

  @override
  Future<bool> getLoggedStatus() async {
    SharedPreferences sf = await SharedPreferences.getInstance();
    return sf.getBool('IS_LOGGED') ?? false;
  }

  @override
  Future<void> saveUserToken(String token) async {
    SharedPreferences sf = await SharedPreferences.getInstance();
    sf.setString('USER_TOKEN', token);
  }

  @override
  Future<String> getUserToken() async {
    SharedPreferences sf = await SharedPreferences.getInstance();
    return sf.getString('USER_TOKEN') ?? '';
  }

  @override
  Future<void> saveUserRefreshToken(String refreshToken) async {
    SharedPreferences sf = await SharedPreferences.getInstance();
    sf.setString('USER_REFRESH_TOKEN', refreshToken);
  }

  @override
  Future<String> getUserRefreshToken() async {
    SharedPreferences sf = await SharedPreferences.getInstance();
    return sf.getString('USER_REFRESH_TOKEN') ?? '';
  }
}
