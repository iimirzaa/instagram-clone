import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:template/core/error/error_messages.dart';
import 'package:template/core/error/failure.dart';

Failure mapFirebaseError(FirebaseException e, StackTrace? s) {
  Failure invalid(String field, String message) => ValidationFailure(
        message: message,
        fieldErrors: {field: [message]},
        code: e.code,
        cause: e,
        stackTrace: s,
      );

  return switch (e.code) {
    'email-already-in-use' => invalid('email', 'This email is already registered.'),
    'invalid-email' => invalid('email', 'Please enter a valid email.'),
    'weak-password' => invalid('password', 'Please choose a stronger password.'),
    'network-request-failed' || 'unavailable' =>
      NoConnectionFailure(cause: e, stackTrace: s),
    'deadline-exceeded' => TimeoutFailure(cause: e, stackTrace: s),
    'too-many-requests' => RateLimitFailure(
        message: 'Too many attempts. Please wait.', code: e.code, cause: e),
    'permission-denied' => ForbiddenFailure(
        message: 'You do not have permission to do that.', code: e.code, cause: e),
    _ => UnknownFailure(
        message: 'Something went wrong. Please try again.', code: e.code, cause: e),
  };
}
Failure mapFirebaseAuthError(
  FirebaseAuthException error,
  StackTrace? stackTrace,
) {
  switch (error.code) {
    case 'email-already-in-use':
      return ValidationFailure(
        message: 'This email is already registered.',
        fieldErrors: {
          'email': ['This email is already registered.'],
        },
        code: error.code,
      );

    case 'weak-password':
      return ValidationFailure(
        message: 'Password is too weak.',
        fieldErrors: {
          'password': ['Password is too weak.'],
        },
        code: error.code,
      );

    case 'invalid-email':
      return ValidationFailure(
        message: 'Please enter a valid email.',
        fieldErrors: {
          'email': ['Please enter a valid email.'],
        },
        code: error.code,
      );

    default:
      return AuthFailure(
        message: error.message?? ErrorMessages().fallback,
        code: error.code,
        cause: error,
        stackTrace: stackTrace,
      );
  }
}