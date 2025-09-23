import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';
import 'package:veagle/data/remote/auth/models/user/user.dart';

class SharedPrefsManager {
  Future<void> init() async {
    _prefs = SharedPreferencesAsync();
    return;
  }

  late SharedPreferencesAsync _prefs;

  // Use this function on app_initialization if you want to reset App data.
  Future<void> clear() async {
    await _prefs.clear();
  }

  Future<void> setToken(String token) async {
    await _prefs.setString(SharedPrefsKeys.token, token);
  }

  Future<String?> getToken() async {
    return _prefs.getString(SharedPrefsKeys.token);
  }

  Future<void> setUserProfile(User user) async {
    await _prefs.setString(SharedPrefsKeys.user, jsonEncode(user));
  }

  Future<User?> getUserProfile() async {
    final userString = await _prefs.getString(SharedPrefsKeys.user);
    if(userString != null) {
      return User.fromJson(jsonDecode(userString));
    }
    return null;
  }

}

abstract class SharedPrefsKeys {
  static const String token = 'token';
  static const String user = 'user';
}
