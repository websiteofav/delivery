import 'package:deliver/constants/user_preferences_constant.dart';
import 'package:shared_preferences/shared_preferences.dart';

class UserPreferences {
  static Future<void> setUserToken(String userToken) async {
    final pref = await SharedPreferences.getInstance();
    pref.setString(UserPreferencesConstants.userToken, userToken);
  }

  static Future<String?> getUserToken() async {
    final pref = await SharedPreferences.getInstance();
    return pref.getString(UserPreferencesConstants.userToken);
  }
}
