import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';
import '../config/app_config.dart';

class LocalStorage {
  final SharedPreferences _prefs;

  LocalStorage(this._prefs);

  // Token
  Future<void> saveToken(String token) async {
    await _prefs.setString(AppConfig.tokenKey, token);
  }

  Future<String?> getToken() async {
    return _prefs.getString(AppConfig.tokenKey);
  }

  // User data
  Future<void> saveUser(Map<String, dynamic> user) async {
    await _prefs.setString(AppConfig.userKey, jsonEncode(user));
  }

  Future<Map<String, dynamic>?> getUser() async {
    final userStr = _prefs.getString(AppConfig.userKey);
    if (userStr == null) return null;
    return jsonDecode(userStr);
  }

  // Role
  Future<void> saveRole(String role) async {
    await _prefs.setString(AppConfig.roleKey, role);
  }

  Future<String?> getRole() async {
    return _prefs.getString(AppConfig.roleKey);
  }

  // Clear auth
  Future<void> clearAuth() async {
    await _prefs.remove(AppConfig.tokenKey);
    await _prefs.remove(AppConfig.userKey);
    await _prefs.remove(AppConfig.roleKey);
  }

  // Check if logged in
  Future<bool> isLoggedIn() async {
    final token = await getToken();
    return token != null;
  }
}
