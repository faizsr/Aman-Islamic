import 'package:aman_mobile/src/features/profile/data/data_sources/user/local/user_local_data_source.dart';
import 'package:hive_ce/hive.dart';

class UserLocalDataSourceImpl implements UserLocalDataSource {
  final String _userSettingsKey = 'user-settings';

  @override
  Future<String> getAppTheme() async {
    final userSettingsBox = await Hive.openBox(_userSettingsKey);
    final result = userSettingsBox.get('theme');
    if (result != null) {
      return result as String;
    } else {
      return 'system';
    }
  }

  @override
  Future<void> saveAppTheme(String theme) async {
    final userSettingsBox = await Hive.openBox(_userSettingsKey);
    userSettingsBox.put('theme', theme);
  }
}
