import 'package:shared_preferences/shared_preferences.dart';

class StorageService {
  static late SharedPreferences _prefs;
  static const _token = 'token', _seen = 'seen_onboarding';

  static Future<void> init() async =>
      _prefs = await SharedPreferences.getInstance();

  static String? get token => _prefs.getString(_token);
  static Future<void> saveToken(String value) => _prefs.setString(_token, value);
  static Future<void> clearToken() => _prefs.remove(_token);

  static bool get seenOnboarding => _prefs.getBool(_seen) ?? false;
  static Future<void> setSeenOnboarding() => _prefs.setBool(_seen, true);
}
