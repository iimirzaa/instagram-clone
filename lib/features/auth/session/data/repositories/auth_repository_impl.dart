import 'package:firebase_auth/firebase_auth.dart';
import 'package:template/core/error/result.dart';
import 'package:template/core/network/base_repository.dart';
import 'package:template/features/auth/session/data/models/user_model.dart';
import 'package:template/features/auth/session/data/remote/auth_remote.dart';
import 'package:template/features/auth/session/domain/entities/user_entity.dart';
import 'package:template/features/auth/session/domain/repositories/auth_repository.dart';

class AuthRepositoryImpl with BaseRepository implements AuthRepository {
  final AuthRemoteDataSource _remote;
  AuthRepositoryImpl(this._remote);

  UserEntity _map(User user) => UserModel(
    id: user.uid,
    username: user.displayName ?? '',
    email: user.email ?? '',
  );
  @override
  Future<Result<void>> signUp({
    required String username,
    required String email,
    required String password,
  }) => guard(
    () async => _remote.createAccount(
      username: username,
      email: email,
      password: password,
    ),
  );
  @override
  Future<Result<UserEntity>> login({
    required String email,
    required String password,
  }) => guard(() async {
    final user = await _remote.signIn(email, password);
    return _map(user);
  });
}
