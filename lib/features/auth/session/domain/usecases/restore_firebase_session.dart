import 'package:template/core/error/result.dart';
import '../entities/user_entity.dart';
import '../repositories/session_repository.dart';


class RestoreFirebaseSessionUseCase {
  final SessionRepository repository;

  RestoreFirebaseSessionUseCase(this.repository);

  Future<Result<UserEntity?>> call() {
    return repository.restoreSession();
  }
}