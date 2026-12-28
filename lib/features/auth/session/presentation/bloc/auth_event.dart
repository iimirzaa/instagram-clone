
part of 'auth_bloc.dart';

sealed class AuthEvent {}

final class SignupUsernameChanged extends AuthEvent {
  final String username;

  SignupUsernameChanged(this.username);
}

final class SignupEmailChanged extends AuthEvent {
  final String email;

  SignupEmailChanged(this.email);
}

final class SignupPasswordChanged extends AuthEvent {
  final String password;

  SignupPasswordChanged(this.password);
}

final class SignupConfirmPasswordChanged extends AuthEvent {
  final String confirmPassword;

  SignupConfirmPasswordChanged(this.confirmPassword);
}

final class SignupSubmitted extends AuthEvent {}
