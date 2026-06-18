import 'package:flutter_bloc/flutter_bloc.dart';
import '../../data/repositories/auth_repository_impl.dart';
import '../../../../core/errors/exceptions.dart';
import 'auth_state.dart';

class AuthCubit extends Cubit<AuthState> {
  final AuthRepository _repository;

  AuthCubit(this._repository) : super(AuthInitial());

  // Check if user is logged in (for Splash screen)
  Future<void> checkAuthStatus() async {
    emit(AuthLoading());
    try {
      final isLoggedIn = await _repository.isLoggedIn();
      if (isLoggedIn) {
        final user = await _repository.getCachedUser();
        if (user != null) {
          emit(AuthAuthenticated(user));
        } else {
          emit(AuthUnauthenticated());
        }
      } else {
        emit(AuthUnauthenticated());
      }
    } catch (e) {
      emit(AuthUnauthenticated());
    }
  }

  // Student Login
  Future<void> login({required int studentId, required String password}) async {
    emit(AuthLoading());
    try {
      final user = await _repository.login(
        studentId: studentId,
        password: password,
      );
      emit(AuthAuthenticated(user));
    } on UnauthorizedException catch (e) {
      emit(AuthError('Student ID or password is incorrect'));
    } on NetworkException catch (e) {
      emit(AuthError('No internet connection'));
    } catch (e) {
      emit(AuthError('Login failed. Please try again.'));
    }
  }

  // Register
  Future<void> register({
    required int studentId,
    required String firstName,
    required String lastName,
    required String email,
    required String password,
  }) async {
    emit(AuthLoading());
    try {
      final user = await _repository.register(
        studentId: studentId,
        firstName: firstName,
        lastName: lastName,
        email: email,
        password: password,
      );
      emit(AuthAuthenticated(user));
    } on BadRequestException catch (e) {
      emit(AuthError(e.message));
    } on NetworkException catch (e) {
      emit(AuthError('No internet connection'));
    } catch (e) {
      emit(AuthError('Registration failed. Please try again.'));
    }
  }

  // Logout
  Future<void> logout() async {
    await _repository.logout();
    emit(AuthUnauthenticated());
  }
}
