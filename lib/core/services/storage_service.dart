import 'package:shared_preferences/shared_preferences.dart';

class StorageService {
  static const _tokenKey = 'token';
  static const _onboardingKey = 'onboarding_seen';
  static late SharedPreferences _prefs;

  static Future<void> init() async => _prefs = await SharedPreferences.getInstance();

  static String? get token => _prefs.getString(_tokenKey);
  static Future<void> saveToken(String token) => _prefs.setString(_tokenKey, token);
  static Future<void> clearToken() => _prefs.remove(_tokenKey);

  static bool get onboardingSeen => _prefs.getBool(_onboardingKey) ?? false;
  static Future<void> setOnboardingSeen() => _prefs.setBool(_onboardingKey, true);
}
