import '../models/login_response_model.dart';
import '../models/user_model.dart';

class AuthMockDataSource {
  // Mock users database
  final Map<String, dynamic> _mockUsers = {
    // Student users
    '12200707': {
      'password': '123456',
      'user': {
        'id': 1,
        'studentId': 12200238,
        'firstName': 'Mohamed',
        'lastName': 'Hany',
        'email': 'mohamed.hany@example.com',
        'role': 'student',
      },
    },
    '12300707': {
      'password': 'ayman123',
      'user': {
        'id': 2,
        'studentId': 12300707,
        'firstName': 'Ayman',
        'lastName': 'Mossad',
        'email': 'ayman.mossad@example.com',
        'role': 'student',
      },
    },
  };

  // Student Login
  Future<LoginResponseModel> login({
    required int studentId,
    required String password,
  }) async {
    // Simulate network delay
    await Future.delayed(const Duration(seconds: 1));

    final key = studentId.toString();
    final userData = _mockUsers[key];

    if (userData == null) {
      throw Exception('Student ID not found');
    }

    if (userData['password'] != password) {
      throw Exception('Invalid password');
    }

    return LoginResponseModel(
      accessToken: 'mock_token_student_$studentId',
      user: UserModel.fromJson(userData['user']),
    );
  }

  // Register (mock)
  Future<LoginResponseModel> register({
    required int studentId,
    required String firstName,
    required String lastName,
    required String email,
    required String password,
  }) async {
    await Future.delayed(const Duration(milliseconds: 500));

    // Check if student ID already exists
    if (_mockUsers.containsKey(studentId.toString())) {
      throw Exception('Student ID already exists');
    }

    // Create new user
    final newUser = UserModel(
      id: _mockUsers.length + 1,
      studentId: studentId,
      firstName: firstName,
      lastName: lastName,
      email: email,
      role: 'student',
    );

    return LoginResponseModel(
      accessToken: 'mock_token_new_$studentId',
      user: newUser,
    );
  }

  // Get Profile (mock)
  Future<UserModel> getProfile(String token) async {
    await Future.delayed(const Duration(milliseconds: 300));

    // Extract user from token (simplified)
    if (token.contains('student_10001')) {
      return UserModel.fromJson(_mockUsers['10001']['user']);
    } else if (token.contains('admin')) {
      return UserModel.fromJson(_mockUsers['admin@college.edu']['user']);
    }

    throw Exception('Invalid token');
  }

  // Logout (mock)
  Future<void> logout() async {
    await Future.delayed(const Duration(milliseconds: 200));
    // Nothing to do in mock
  }
}
