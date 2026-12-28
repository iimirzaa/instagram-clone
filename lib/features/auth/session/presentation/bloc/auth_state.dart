
part of 'auth_bloc.dart';

enum AuthStatus {
  initial,
  loading,
  success,
  failure,
}

class AuthState extends Equatable {
  final AuthStatus status;

  final String username;
  final String email;
  final String password;
  final String confirmPassword;

  final String? usernameError;
  final String? emailError;
  final String? passwordError;
  final String? confirmPasswordError;

  final String? message;

  const AuthState({
    this.status = AuthStatus.initial,
    this.username = '',
    this.email = '',
    this.password = '',
    this.confirmPassword = '',
    this.usernameError,
    this.emailError,
    this.passwordError,
    this.confirmPasswordError,
    this.message,
  });

  static const _unset = Object();

  AuthState copyWith({
    AuthStatus? status,
    String? username,
    String? email,
    String? password,
    String? confirmPassword,
    Object? usernameError = _unset,
    Object? emailError = _unset,
    Object? passwordError = _unset,
    Object? confirmPasswordError = _unset,
    Object? message = _unset,
  }) {
    return AuthState(
      status: status ?? this.status,
      username: username ?? this.username,
      email: email ?? this.email,
      password: password ?? this.password,
      confirmPassword: confirmPassword ?? this.confirmPassword,
      usernameError: identical(usernameError, _unset)
          ? this.usernameError
          : usernameError as String?,
      emailError: identical(emailError, _unset)
          ? this.emailError
          : emailError as String?,
      passwordError: identical(passwordError, _unset)
          ? this.passwordError
          : passwordError as String?,
      confirmPasswordError: identical(confirmPasswordError, _unset)
          ? this.confirmPasswordError
          : confirmPasswordError as String?,
      message: identical(message, _unset)
          ? this.message
          : message as String?,
    );
  }

  @override
  List<Object?> get props => [
        status,
        username,
        email,
        password,
        confirmPassword,
        usernameError,
        emailError,
        passwordError,
        confirmPasswordError,
        message,
      ];
}
