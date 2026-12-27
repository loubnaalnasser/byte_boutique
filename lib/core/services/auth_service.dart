import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../features/auth/data/model/login_model.dart';

import '../utils/api_constants.dart';
import 'api_client.dart';
import 'storage_service.dart';

class AuthService {
  AuthService({ApiClient? apiClient}) : _apiClient = apiClient ?? ApiClient();

  final ApiClient _apiClient;
  bool _isLoggingIn = false;

  Future<LoginModel?> login({
    required String username,
    required String password,
  }) async {
    if (_isLoggingIn || username.trim().isEmpty || password.trim().isEmpty) {
      return null;
    }

    _isLoggingIn = true;
    try {
      final data = await _apiClient.postForm(
        endpoint: ApiConstants.loginEndpoint,
        fields: {'username': username.trim(), 'password': password},
      );
      if (data == null) return null;

      final user = LoginModel.fromJson(data);
      final token = user.accessToken.trim();
      if (token.isEmpty || user.id <= 0 || user.username.trim().isEmpty) {
        debugPrint('Login response missing session data');
        return null;
      }

      final preferences = await SharedPreferences.getInstance();
      try {
        await StorageService.saveToken(token);
      } finally {
        await preferences.reload();
      }
      if (StorageService.token != token) {
        debugPrint('Session was not saved');
        return null;
      }
      return user;
    } catch (error) {
      debugPrint('Login failed: ${error.runtimeType}');
      return null;
    } finally {
      _isLoggingIn = false;
    }
  }
}
