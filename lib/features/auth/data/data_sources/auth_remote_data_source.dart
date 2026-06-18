import '../../../../core/api/api_client.dart';
import '../../../../core/api/api_endpoints.dart';
import '../models/login_response_model.dart';
import '../models/user_model.dart';

class AuthRemoteDataSource {
  final ApiClient _apiClient;

  AuthRemoteDataSource(this._apiClient);

  // Student Login
  Future<LoginResponseModel> login({
    required int studentId,
    required String password,
  }) async {
    final response = await _apiClient.post(
      ApiEndpoints.login,
      data: {'studentId': studentId, 'password': password},
    );

    return LoginResponseModel.fromJson(response.data);
  }

  // Student Register
  Future<LoginResponseModel> register({
    required int studentId,
    required String firstName,
    required String lastName,
    required String email,
    required String password,
  }) async {
    final response = await _apiClient.post(
      ApiEndpoints.register,
      data: {
        'studentId': studentId,
        'firstName': firstName,
        'lastName': lastName,
        'email': email,
        'password': password,
      },
    );

    return LoginResponseModel.fromJson(response.data);
  }

  // Get Profile
  Future<UserModel> getProfile() async {
    final response = await _apiClient.get(ApiEndpoints.profile);
    return UserModel.fromJson(response.data);
  }

  // Logout
  Future<void> logout() async {
    await _apiClient.post(ApiEndpoints.logout);
  }
}
