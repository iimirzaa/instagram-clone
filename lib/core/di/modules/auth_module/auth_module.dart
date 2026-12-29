import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:template/core/config/app_config.dart';
import 'package:template/core/di/modules/core_module/core_module.dart';
import 'package:template/core/di/service_locator.dart';
import 'package:template/core/network/dio_factory.dart';
import 'package:template/core/network/interceptors/auth_interceptor.dart';
import 'package:template/core/network/session_refresher.dart';
import 'package:template/features/auth/session/data/auth_event_bus.dart';
import 'package:template/features/auth/session/data/local/secure_token_store.dart';
import 'package:template/features/auth/session/data/remote/auth_remote.dart';
import 'package:template/features/auth/session/data/remote/firebase_data_source.dart';
import 'package:template/features/auth/session/data/repositories/auth_repository_impl.dart';
import 'package:template/features/auth/session/data/repositories/session_repository_impl.dart';
import 'package:template/features/auth/session/domain/repositories/auth_repository.dart';
import 'package:template/features/auth/session/domain/repositories/session_repository.dart';
import 'package:template/features/auth/session/domain/repositories/token_store.dart';
import 'package:template/features/auth/session/domain/usecases/forget_password_usecase.dart';
import 'package:template/features/auth/session/domain/usecases/google_signin_usecase.dart';
import 'package:template/features/auth/session/domain/usecases/login_usecase.dart.dart';
import 'package:template/features/auth/session/domain/usecases/restore_firebase_session.dart';
import 'package:template/features/auth/session/domain/usecases/restore_session_usecase.dart';
import 'package:template/features/auth/session/domain/usecases/save_session_usecase.dart';
import 'package:template/features/auth/session/domain/usecases/sign_out_usecase.dart';
import 'package:template/features/auth/session/domain/usecases/signup_usecase.dart';
import 'package:template/features/auth/session/presentation/bloc/auth_bloc.dart';

void registerAuthModule() {
  sl.registerLazySingleton<AuthEventBus>(() => AuthEventBus());
  sl.registerLazySingleton<TokenStore>(() => SecureTokenStore());
  sl.registerLazySingleton<FirebaseAuth>(() => FirebaseAuth.instance);
  sl.registerLazySingleton<FirebaseFirestore>(() => FirebaseFirestore.instance);
  sl.registerLazySingleton<FirebaseSessionDataSource>(
    ()=>FirebaseSessionDataSourceImpl(sl())
  );
  sl.registerLazySingleton<SessionRepository>(
    () => SessionRepositoryImpl(
      createDio(baseUrl: AppConfig.baseUrl, enableRetry: false),
      sl()
    ),
  );

  sl.registerLazySingleton<RestoreFirebaseSessionUseCase>
  (
    ()=>RestoreFirebaseSessionUseCase(sl())
  );

  sl.registerLazySingleton<RestoreSessionUseCase>(
    () => RestoreSessionUseCase(sl()),
  );
  sl.registerLazySingleton<SaveSessionUseCase>(() => SaveSessionUseCase(sl()));
  sl.registerLazySingleton<SignOutUseCase>(
    () => SignOutUseCase(sl()),
  );

  sl.registerLazySingleton<SessionRefresher>(
    () => SessionRefresher(sl(), sl(), sl<AuthEventBus>()),
  );
  sl.registerLazySingleton<AuthRemoteDataSource>(
   ()=>AuthRemoteDataSource(sl(),sl())
  );
  sl.registerLazySingleton<AuthRepository>(
    ()=>AuthRepositoryImpl(sl())
    );
  sl.registerLazySingleton<SignUpUseCase>(
    ()=>SignUpUseCase(sl<AuthRepository>()),
  );
  sl.registerLazySingleton<SignInWithGoogle>(
    ()=>SignInWithGoogle(sl())
  );
  sl.registerLazySingleton<LoginUseCase>(
   ()=>LoginUseCase(sl())
  );
   sl.registerLazySingleton<ForgetPasswordUsecase>(
    ()=>ForgetPasswordUsecase(sl())
  );
  sl.registerLazySingleton<AuthBloc>(
    ()=>AuthBloc(signUpUseCase: sl<SignUpUseCase>(),loginUseCase: sl<LoginUseCase>(),googleSignIn: sl<SignInWithGoogle>(),forgetPassword: sl<ForgetPasswordUsecase>()),
    dispose: (bloc)=>bloc.close()
  );
 
  authInterceptorFactory = (dio) =>
      AuthInterceptor(dio, sl<TokenStore>(), sl<SessionRefresher>());
}
