import '../../../../core/storage/local_storage.dart';
import '../models/user_model.dart';
import '../models/login_response_model.dart';

class AuthLocalDataSource {
  final LocalStorage _storage;

  AuthLocalDataSource(this._storage);

  Future<void> saveLoginData(LoginResponseModel response) async {
    print('LOGIN TOKEN TO SAVE => ${response.accessToken}');

    await _storage.saveToken(response.accessToken);
    await _storage.saveUser(response.user.toJson());

    final savedToken = await _storage.getToken();
    print('TOKEN AFTER SAVE => $savedToken');
  }

  Future<UserModel?> getCachedUser() async {
    final userData = await _storage.getUser();
    if (userData == null) return null;
    return UserModel.fromJson(userData);
  }

  Future<void> clearAuthData() async {
    await _storage.clearAuth();
  }

  Future<bool> isLoggedIn() async {
    return await _storage.isLoggedIn();
  }

  Future<String?> getRole() async {
    return await _storage.getRole();
  }
}
