import 'package:equatable/equatable.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:template/core/routes/routes_name.dart';

import 'package:template/features/auth/session/domain/usecases/restore_firebase_session.dart';


part 'splash_event.dart';
part 'splash_state.dart';

class SplashBloc extends Bloc<SplashEvent, SplashState> {
  final RestoreFirebaseSessionUseCase _restoreSession;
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

    result.fold(
      (user) {
        final nextRoute = user == null ? RoutesName.login : RoutesName.home;

        emit(SplashState(status: SplashStatus.done, nextRoute: nextRoute));
      },
      (failure) {
        emit(
          const SplashState(
            status: SplashStatus.done,
            nextRoute: RoutesName.login,
          ),
        );
      },
    );
  }
}
