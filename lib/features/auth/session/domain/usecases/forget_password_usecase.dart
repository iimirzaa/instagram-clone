import 'package:template/core/error/result.dart';
import 'package:template/features/auth/session/domain/repositories/auth_repository.dart';

class ForgetPasswordUsecase {
  final AuthRepository _repository;
  const ForgetPasswordUsecase(this._repository);
  Future <Result<void>> call({required String email})=> _repository.forgetPassword(email: email);
}
