
part of 'auth_bloc.dart';

sealed class AuthEvent {}

final class SignupUsernameChanged extends AuthEvent {
  final String username;

  SignupUsernameChanged(this.username);
}

final class EmailChanged extends AuthEvent {
  final String email;

  EmailChanged(this.email);
}
final class LoginEmailChanged extends AuthEvent {
  final String email;

  LoginEmailChanged(this.email);
}


final class SignupPasswordChanged extends AuthEvent {
  final String password;

  SignupPasswordChanged(this.password);
}

final class LoginPasswordChanged extends AuthEvent {
  final String password;

  LoginPasswordChanged(this.password);
}

final class SignupConfirmPasswordChanged extends AuthEvent {
  final String confirmPassword;

  SignupConfirmPasswordChanged(this.confirmPassword);
}
final class ForgetPasswordRequested extends AuthEvent{}
final class GoogleSignInRequested extends AuthEvent{}
final class AuthResetRequested extends AuthEvent {}
final class SignupSubmitted extends AuthEvent {}
final class LoginSubmitted extends AuthEvent{}
