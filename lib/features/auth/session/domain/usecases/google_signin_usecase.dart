import 'package:template/core/error/result.dart';

import '../entities/user_entity.dart';
import '../repositories/auth_repository.dart';

/// Signs in using the user's Google account.
class SignInWithGoogle {
  final AuthRepository repository;

  SignInWithGoogle(this.repository);

  Future <Result<UserEntity>> call() {
    return repository.signInWithGoogle();
  }
}