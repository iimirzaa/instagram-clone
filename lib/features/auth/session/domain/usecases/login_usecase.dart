import 'package:template/core/error/result.dart';
import 'package:template/features/auth/session/domain/entities/user_entity.dart';
import 'package:template/features/auth/session/domain/repositories/auth_repository.dart';

class LoginUseCase{
  final AuthRepository _repository;
  LoginUseCase(this._repository);
  Future <Result<UserEntity>>  call({required  String email,
  required String password
  })=> _repository.login(email: email, password: password);
}