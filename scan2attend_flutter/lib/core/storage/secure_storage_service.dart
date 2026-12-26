import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class SecureStorageService {
  final FlutterSecureStorage _storage;

  SecureStorageService(this._storage);

  static const _tokenKey = 'auth_token';
  static const _roleKey = 'user_role';

  /// Save the access JWT token
  Future<void> saveToken(String token) async {
    await _storage.write(key: _tokenKey, value: token);
  }

  /// Read the access JWT token
  Future<String?> getToken() async {
    return await _storage.read(key: _tokenKey);
  }

  static const _userProfileKey = 'user_profile';

  /// Save the user's role (STUDENT, FACULTY, ADMIN)
  Future<void> saveRole(String role) async {
    await _storage.write(key: _roleKey, value: role);
  }

  /// Read the user's role
  Future<String?> getRole() async {
    return await _storage.read(key: _roleKey);
  }

  /// Save the user profile metadata as serialized JSON
  Future<void> saveUserProfile(String profileJson) async {
    await _storage.write(key: _userProfileKey, value: profileJson);
  }

  /// Read the user profile metadata serialized JSON
  Future<String?> getUserProfile() async {
    return await _storage.read(key: _userProfileKey);
  }

  /// Wipe all cached authentication data (used on logout/expiry)
  Future<void> clearAuthData() async {
    await _storage.delete(key: _tokenKey);
    await _storage.delete(key: _roleKey);
    await _storage.delete(key: _userProfileKey);
  }
}
