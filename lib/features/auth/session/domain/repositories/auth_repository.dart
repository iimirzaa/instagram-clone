import 'package:template/core/error/result.dart';

abstract class AuthRepository {
  Future <Result<void>> signUp({
    required String username,
    required String email,
    required String password,

  });
}