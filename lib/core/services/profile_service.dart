import 'package:flutter/foundation.dart';
import '../../features/profile/data/model/profile_model.dart';
import '../utils/api_constants.dart';
import 'api_client.dart';

class ProfileService {
  ProfileService({ApiClient? apiClient})
      : _apiClient = apiClient ?? ApiClient();

  final ApiClient _apiClient;
  Future<ProfileModel?>? _pending;

  Future<ProfileModel?> getProfile() =>
      _pending ??= _fetchProfile().whenComplete(() => _pending = null);

  Future<ProfileModel?> _fetchProfile() async {
    try {
      final data = await _apiClient.get(
        baseUrl: ApiConstants.fakeStoreBaseUrl,
        endpoint: ApiConstants.profileEndpoint,
      );
      if (data == null) return null;

      final profile = ProfileModel.fromJson(data);
      if (profile.id <= 0 ||
          profile.email.trim().isEmpty ||
          (profile.fullName.isEmpty && profile.username.trim().isEmpty)) {
        debugPrint('Profile response missing user data');
        return null;
      }

      return profile;
    } catch (error) {
      debugPrint('Profile failed: ${error.runtimeType}');
      return null;
    }
  }
}
