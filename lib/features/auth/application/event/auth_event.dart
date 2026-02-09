abstract class AuthEvent {}

class LoginEvent extends AuthEvent {
  final String username;
  final String password;
  LoginEvent({required this.username, required this.password});
}

class RegisterEvent extends AuthEvent {
  final String email;
  final String username;
  final String password;
  final String full_name;
  RegisterEvent({
    required this.email,
    required this.username,
    required this.password,
    required this.full_name,
  });
}

class LogoutEvent extends AuthEvent{}

class CheckAuthEvent extends AuthEvent{}