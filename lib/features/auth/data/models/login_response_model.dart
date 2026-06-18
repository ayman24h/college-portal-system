import 'user_model.dart';

class LoginResponseModel {
  final String accessToken;
  final UserModel user;

  const LoginResponseModel({required this.accessToken, required this.user});

  factory LoginResponseModel.fromJson(Map<String, dynamic> json) {
    final token = json['token'] ?? json['access_token'];

    if (token == null) {
      throw Exception('Login token not found in response');
    }

    return LoginResponseModel(
      accessToken: token as String,
      user: UserModel.fromJson(json['user'] as Map<String, dynamic>),
    );
  }

  Map<String, dynamic> toJson() {
    return {'token': accessToken, 'user': user.toJson()};
  }
}
