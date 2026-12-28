import 'package:template/core/error/result.dart';

import '../repositories/auth_repository.dart';

class SignUpUseCase {
  final AuthRepository repository;
  SignUpUseCase(this.repository);

  Future <Result<void>> call({
    required String username,
    required String email,
    required String password,

  }) =>  repository.signUp(
    username: username, email: email, password: password, 
  );
}
