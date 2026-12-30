import 'package:template/core/error/result.dart';
import 'package:template/features/auth/session/domain/entities/user_entity.dart';

abstract class AuthRepository {
  Future <Result<void>> signUp({
    required String username,
    required String email,
    required String password,
  });
  Future <Result<UserEntity>> login({
  required String email,
  required String password,
  });
  Future <Result<UserEntity>> signInWithGoogle();
  Future <Result<void>> forgetPassword({required String email});
  Future<Result<void>> signOut();
}