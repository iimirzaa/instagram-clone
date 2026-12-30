import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:template/core/utils/validators.dart';
import 'package:template/features/auth/session/domain/usecases/forget_password_usecase.dart';
import 'package:template/features/auth/session/domain/usecases/google_signin_usecase.dart';
import 'package:template/features/auth/session/domain/usecases/login_usecase.dart';

import 'package:template/features/auth/session/domain/usecases/signup_usecase.dart';

part 'auth_event.dart';
part 'auth_state.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  final SignUpUseCase signUpUseCase;
  final LoginUseCase loginUseCase;
  final SignInWithGoogle googleSignIn;
  final ForgetPasswordUsecase forgetPassword;

  AuthBloc({
    required this.signUpUseCase,
    required this.loginUseCase,
    required this.googleSignIn,
    required this.forgetPassword,
  }) : super(AuthState()) {
    on<SignupUsernameChanged>(_onUsernameChanged);
    on<EmailChanged>(_onEmailChanged);
    on<LoginEmailChanged>(_onLoginEmailChanged);
    on<SignupPasswordChanged>(_onPasswordChanged);
    on<SignupConfirmPasswordChanged>(_onConfirmPasswordChanged);
    on<SignupSubmitted>(_onSignupSubmitted);
    on<LoginPasswordChanged>(_onLoginPasswordChanged);
    on<AuthResetRequested>(_onReset);
    on<LoginSubmitted>(_onLoginSubmitted);
    on<GoogleSignInRequested>(_onGoogleSignIn);
    on<ForgetPasswordRequested>(_onForgetPassword);
  }

  // Username changed
  void _onUsernameChanged(
    SignupUsernameChanged event,
    Emitter<AuthState> emit,
  ) {
    final error = Validators.username()(event.username);

    emit(state.copyWith(username: event.username, usernameError: error));
  }

  // Email changed
  void _onEmailChanged(EmailChanged event, Emitter<AuthState> emit) {
    final error = Validators.email()(event.email);

    emit(state.copyWith(email: event.email, emailError: error));
  }

  void _onLoginEmailChanged(LoginEmailChanged event, Emitter<AuthState> emit) {
    final error = Validators.email()(event.email);

    emit(state.copyWith(email: event.email, emailError: error));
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
        : _validateConfirmPassword(event.password, state.confirmPassword);

    emit(
      state.copyWith(
        password: event.password,
        passwordError: error,
        confirmPasswordError: confirmError,
      ),
    );
  }

  void _onLoginPasswordChanged(
    LoginPasswordChanged event,
    Emitter<AuthState> emit,
  ) {
    final error = Validators.password(policy: PasswordPolicy.signIn)(
      event.password,
    );
    emit(state.copyWith(password: event.password, passwordError: error));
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
  String? _validateConfirmPassword(String password, String confirmPassword) {
    if (confirmPassword.isEmpty) {
      return 'Please confirm your password';
    }

    if (password != confirmPassword) {
      return 'Passwords do not match';
    }

    return null;
  }

  // Auth Resest Requested
  void _onReset(AuthResetRequested event, Emitter<AuthState> emit) {
    emit(const AuthState());
  }

  // Signup button pressed
  Future<void> _onSignupSubmitted(
    SignupSubmitted event,
    Emitter<AuthState> emit,
  ) async {
    final usernameError = Validators.username()(state.username);
    final emailError = Validators.email()(state.email);
    final passwordError = Validators.password(policy: PasswordPolicy.signUp)(
      state.password,
    );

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

    emit(state.copyWith(status: AuthStatus.loading, message: null));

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
          state.copyWith(status: AuthStatus.failure, message: failure.message),
        );
      },
    );
  }

  Future<void> _onLoginSubmitted(
    LoginSubmitted event,
    Emitter<AuthState> emit,
  ) async {
    // Validate email
    final emailError = Validators.email()(state.email);

    // Validate password using sign-in policy
    final passwordError = Validators.password(policy: PasswordPolicy.signIn)(
      state.password,
    );

    // Update validation errors
    emit(state.copyWith(emailError: emailError, passwordError: passwordError));

    // Stop if validation fails
    if (emailError != null || passwordError != null) {
      return;
    }

    // Show loading
    emit(state.copyWith(status: AuthStatus.loading, message: null));

    // Call login use case
    final result = await loginUseCase(
      email: state.email.trim(),
      password: state.password,
    );

    // Handle result
    result.fold(
      (user) {
        
        emit(
          state.copyWith(
            status: AuthStatus.success,
            message: 'Login successful!',
          ),
        );
      },
      (failure) {
        emit(
          state.copyWith(status: AuthStatus.failure, message: failure.message),
        );
      },
    );
  }

  Future<void> _onGoogleSignIn(
    GoogleSignInRequested event,
    Emitter<AuthState> emit,
  ) async {
    emit(state.copyWith(status: AuthStatus.loading, message: null));
    final result = await googleSignIn();

    // Handle result
    result.fold(
      (user) {
        emit(
          state.copyWith(
            status: AuthStatus.success,
            message: 'Login successful!',
          ),
        );
      },
      (failure) {
        emit(
          state.copyWith(status: AuthStatus.failure, message: failure.message),
        );
      },
    );
  }

  Future<void> _onForgetPassword(
    ForgetPasswordRequested event,
    Emitter<AuthState> emit,
  ) async {
    final emailError = Validators.email()(state.email);
    emit(state.copyWith(emailError: emailError));
    if (emailError != null) {
      return;
    }
    // Show loading
    emit(state.copyWith(status: AuthStatus.loading, message: null));
    final result= await forgetPassword(email: state.email);
    result.fold(
    (success) {
      emit(state.copyWith(
        status: AuthStatus.success,
        message: 'Password reset link sent to your email.',
      ));
    },
    (failure) {
      emit(state.copyWith(
        status: AuthStatus.failure,
        message: failure.message,
      ));
    }
    );

  }
}
