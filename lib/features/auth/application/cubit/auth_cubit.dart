import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lms_mobile_app/features/auth/application/state/auth_state.dart';

class AuthCubit extends Cubit<AuthState> {
  AuthCubit() : super(const AuthInitial());

  void login(String username, String password) async {
    emit(const AuthLoading());

    await Future.delayed(const Duration(seconds: 2));

    if (username.isNotEmpty && password.isNotEmpty) {
      emit(AuthAuthenticated(username));
    } else {
      emit(const AuthError("Username dan password tidak valid"));
    }
  }

  void register(String email, String password, String confirmPassword, String name) async {
    emit(const AuthLoading());

    await Future.delayed(const Duration(seconds: 2));

    if (password != confirmPassword) {
      emit(const AuthError("Password tidak sama"));
      return;
    }

    if (email.isEmpty || password.isEmpty || email.isEmpty || email.isEmpty) {
      emit(const AuthError("Lengkapi data tersebut"));
      return;
    }

    emit(AuthAuthenticated(email));
  }

  void logout() {
    emit(const AuthUnauthenticated());
  }
}