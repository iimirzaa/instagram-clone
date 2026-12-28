import 'package:equatable/equatable.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:template/core/routes/routes_name.dart';
import 'package:template/core/utils/app_logger.dart';
import 'package:template/features/auth/session/domain/usecases/restore_session_usecase.dart';

part 'splash_event.dart';
part 'splash_state.dart';

class SplashBloc extends Bloc<SplashEvent, SplashState> {
  final RestoreSessionUseCase _restoreSession;
  SplashBloc(this._restoreSession) : super(const SplashState()) {
    on<SplashStarted>(_onStarted);
  }

  static const _minimumDisplay = Duration(milliseconds: 1200);

  Future<void> _onStarted(
    SplashStarted event,
    Emitter<SplashState> emit,
  ) async {
    emit(const SplashState());
    await Future<void>.delayed(_minimumDisplay);
    final result = await _restoreSession();

    if (result == null) {
     
      emit(
        const SplashState(
          status: SplashStatus.done,
          nextRoute: RoutesName.signup,
        ),
      );
    } else {
      emit(
        const SplashState(
          status: SplashStatus.done,
          nextRoute: RoutesName.home,
        ),
      );
    }
  }
}
