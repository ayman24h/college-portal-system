class AppConfig {
  // Base URL للـ API
  static const String baseUrl = 'http://192.168.0.164:8081/api';
  // Timeouts
  static const int connectTimeout = 30000; // 30 seconds
  static const int receiveTimeout = 30000;

  // Storage keys
  static const String tokenKey = 'access_token';
  static const String userKey = 'user_data';
  static const String roleKey = 'user_role';

  // Pagination
  static const int defaultPageSize = 20;

  // App info
  static const String appName = 'uni';
  static const String appVersion = '1.0.0';
}
