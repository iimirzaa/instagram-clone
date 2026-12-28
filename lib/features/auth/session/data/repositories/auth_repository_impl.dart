import 'package:template/core/error/result.dart';
import 'package:template/core/network/base_repository.dart';
import 'package:template/features/auth/session/data/remote/auth_remote.dart';
import 'package:template/features/auth/session/domain/repositories/auth_repository.dart';

class AuthRepositoryImpl with BaseRepository implements AuthRepository{
  final AuthRemoteDataSource _remote;
  AuthRepositoryImpl(this._remote);
  @override
  Future <Result<void>> signUp({
    required String username,
    required String email,
    required String password,
 
  })=>guard(() => _remote.createAccount(
            username: username,
            email: email,
            password: password,
          
          ));
}