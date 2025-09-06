import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';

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

}

abstract class SharedPrefsKeys {
  static const String token = 'token';
}
