import '../data_sources/auth_remote_data_source.dart';
import '../data_sources/auth_local_data_source.dart';
import '../data_sources/auth_mock_data_source.dart';
import '../models/user_model.dart';
import '../../../../core/errors/exceptions.dart';

class AuthRepository {
  final AuthRemoteDataSource _remoteDataSource;
  final AuthLocalDataSource _localDataSource;
  final AuthMockDataSource _mockDataSource;
  final bool useMockData;
  AuthRepository(
    this._remoteDataSource,
    this._localDataSource,
    this._mockDataSource, {
    this.useMockData = false,
  });

  // Student Login
  Future<UserModel> login({
    required int studentId,
    required String password,
  }) async {
    try {
      final response = useMockData
          ? await _mockDataSource.login(
              studentId: studentId,
              password: password,
            )
          : await _remoteDataSource.login(
              studentId: studentId,
              password: password,
            );

      await _localDataSource.saveLoginData(response);
      return response.user;
    } catch (e) {
      if (e.toString().contains('not found')) {
        throw UnauthorizedException('Student ID not found');
      } else if (e.toString().contains('Invalid password')) {
        throw UnauthorizedException('Invalid password');
      }
      rethrow;
    }
  }

  // Register
  Future<UserModel> register({
    required int studentId,
    required String firstName,
    required String lastName,
    required String email,
    required String password,
  }) async {
    try {
      final response = useMockData
          ? await _mockDataSource.register(
              studentId: studentId,
              firstName: firstName,
              lastName: lastName,
              email: email,
              password: password,
            )
          : await _remoteDataSource.register(
              studentId: studentId,
              firstName: firstName,
              lastName: lastName,
              email: email,
              password: password,
            );

      await _localDataSource.saveLoginData(response);
      return response.user;
    } catch (e) {
      rethrow;
    }
  }

  Future<UserModel?> getCachedUser() async {
    return await _localDataSource.getCachedUser();
  }

  Future<bool> isLoggedIn() async {
    return await _localDataSource.isLoggedIn();
  }

  Future<void> logout() async {
    try {
      if (!useMockData) {
        await _remoteDataSource.logout();
      }
    } catch (_) {
      // Continue even if API call fails
    } finally {
      await _localDataSource.clearAuthData();
    }
  }

  Future<String?> getRole() async {
    return await _localDataSource.getRole();
  }
}
