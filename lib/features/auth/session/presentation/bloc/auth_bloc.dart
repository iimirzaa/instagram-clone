
import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:template/core/utils/validators.dart';


import 'package:template/features/auth/session/domain/usecases/signup_usecase.dart';


part 'auth_event.dart';
part 'auth_state.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  final SignUpUseCase signUpUseCase;

  AuthBloc({
    required this.signUpUseCase,
  }) : super( AuthState()) {
    on<SignupUsernameChanged>(_onUsernameChanged);
    on<SignupEmailChanged>(_onEmailChanged);
    on<SignupPasswordChanged>(_onPasswordChanged);
    on<SignupConfirmPasswordChanged>(_onConfirmPasswordChanged);
    on<SignupSubmitted>(_onSignupSubmitted);
  }

  // Username changed
  void _onUsernameChanged(
    SignupUsernameChanged event,
    Emitter<AuthState> emit,
  ) {
    final error = Validators.username()(event.username);

    emit(
      state.copyWith(
        username: event.username,
        usernameError: error,
      ),
    );
  }

  // Email changed
  void _onEmailChanged(
    SignupEmailChanged event,
    Emitter<AuthState> emit,
  ) {
    final error = Validators.email()(event.email);

    emit(
      state.copyWith(
        email: event.email,
        emailError: error,
      ),
    );
  }

  // Password changed
  void _onPasswordChanged(
    SignupPasswordChanged event,
    Emitter<AuthState> emit,
  ) {
    final error = Validators.password(policy: PasswordPolicy.signUp)(
      event.password,
    );

    final confirmError = state.confirmPassword.isEmpty
        ? null
        : _validateConfirmPassword(
            event.password,
            state.confirmPassword,
          );

    emit(
      state.copyWith(
        password: event.password,
        passwordError: error,
        confirmPasswordError: confirmError,
      ),
    );
  }

  // Confirm password changed
  void _onConfirmPasswordChanged(
    SignupConfirmPasswordChanged event,
    Emitter<AuthState> emit,
  ) {
    final error = _validateConfirmPassword(
      state.password,
      event.confirmPassword,
    );

    emit(
      state.copyWith(
        confirmPassword: event.confirmPassword,
        confirmPasswordError: error,
      ),
    );
  }

  // Compare passwords directly
  String? _validateConfirmPassword(
    String password,
    String confirmPassword,
  ) {
    if (confirmPassword.isEmpty) {
      return 'Please confirm your password';
    }

    if (password != confirmPassword) {
      return 'Passwords do not match';
    }

    return null;
  }

  // Signup button pressed
Future<void> _onSignupSubmitted(
  SignupSubmitted event,
  Emitter<AuthState> emit,
) async {
  final usernameError = Validators.username()(state.username);
  final emailError = Validators.email()(state.email);
  final passwordError =
      Validators.password(policy: PasswordPolicy.signUp)(state.password);

  final confirmPasswordError = _validateConfirmPassword(
    state.password,
    state.confirmPassword,
  );

  emit(
    state.copyWith(
      usernameError: usernameError,
      emailError: emailError,
      passwordError: passwordError,
      confirmPasswordError: confirmPasswordError,
    ),
  );

  if (usernameError != null ||
      emailError != null ||
      passwordError != null ||
      confirmPasswordError != null) {
    return;
  }

  emit(
    state.copyWith(
      status: AuthStatus.loading,
      message: null,
    ),
  );

  final result = await signUpUseCase(
    username: state.username.trim(),
    email: state.email.trim(),
    password: state.password,
  );

  result.fold(
    // SUCCESS
    (data) {
      emit(
        state.copyWith(
          status: AuthStatus.success,
          message: 'Signup successful! Please verify your email.',
        ),
      );
    },

    // FAILURE
    (failure) {
      emit(
        state.copyWith(
          status: AuthStatus.failure,
          message: failure.message,
        ),
      );
    },
  );
}
    
  }

