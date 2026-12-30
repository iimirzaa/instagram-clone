
import 'package:template/core/error/result.dart';
import 'package:template/features/auth/session/domain/repositories/auth_repository.dart';


class SignOutUseCase {
   final AuthRepository _repository;
  // final TokenStore _tokenStore;
  // final RequestCancellationManager _cancelManager;

  // const SignOutUseCase(this._tokenStore, this._cancelManager);
  const SignOutUseCase(this._repository);

  Future<Result<void>> call() async {
    // _cancelManager.cancelAll();
    // await _tokenStore.clear();
    return _repository.signOut();
  }
}
