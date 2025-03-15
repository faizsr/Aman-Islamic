import 'package:shared_preferences/shared_preferences.dart';

class TimezoneHelper {
  final SharedPreferences sf;

  TimezoneHelper(this.sf);

  Future<void> saveTimezone(String timezone) async {
    await sf.setString('LOCAL_TIMEZONE', timezone);
  }

  String getTimezone() {
    return sf.getString('LOCAL_TIMEZONE') ?? '';
  }
}
