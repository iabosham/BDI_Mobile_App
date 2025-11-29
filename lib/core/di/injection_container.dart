import 'package:get_it/get_it.dart';
import 'package:injectable/injectable.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:dio/dio.dart';
import 'package:connectivity_plus/connectivity_plus.dart';

// Features
import '../../features/app/data/datasources/app_local_datasource.dart';
import '../../features/app/data/datasources/app_remote_datasource.dart';
import '../../features/app/data/repositories/app_repository_impl.dart';
import '../../features/app/domain/repositories/app_repository.dart';
import '../../features/app/domain/usecases/get_app_info.dart';
import '../../features/app/domain/usecases/initialize_app.dart';
import '../../features/app/presentation/bloc/app_bloc.dart';

import '../../features/auth/data/datasources/auth_local_datasource.dart';
import '../../features/auth/data/datasources/auth_remote_datasource.dart';
import '../../features/auth/data/repositories/auth_repository_impl.dart';
import '../../features/auth/domain/repositories/auth_repository.dart';
import '../../features/auth/domain/usecases/login.dart';
import '../../features/auth/domain/usecases/logout.dart';
import '../../features/auth/domain/usecases/register.dart';
import '../../features/auth/domain/usecases/check_auth_status.dart';
import '../../features/auth/presentation/bloc/auth_bloc.dart';

import '../../features/language/data/datasources/language_local_datasource.dart';
import '../../features/language/data/repositories/language_repository_impl.dart';
import '../../features/language/domain/repositories/language_repository.dart';
import '../../features/language/domain/usecases/get_saved_language.dart';
import '../../features/language/domain/usecases/save_language.dart';
import '../../features/language/presentation/bloc/language_bloc.dart';

// Core
import '../network/network_info.dart';
import '../network/api_client.dart';
import '../error/failure.dart';

import 'injection_container.config.dart';

final sl = GetIt.instance;

@InjectableInit()
Future<void> init() async {
  await $initGetIt(sl);
  await _initExternal();
}

Future<void> _initExternal() async {
  // SharedPreferences
  final sharedPreferences = await SharedPreferences.getInstance();
  sl.registerLazySingleton(() => sharedPreferences);

  // FlutterSecureStorage
  const secureStorage = FlutterSecureStorage();
  sl.registerLazySingleton(() => secureStorage);

  // Connectivity
  sl.registerLazySingleton(() => Connectivity());

  // Dio
  sl.registerLazySingleton(() => Dio());

  // Network Info
  sl.registerLazySingleton<NetworkInfo>(() => NetworkInfoImpl(sl()));

  // API Client
  sl.registerLazySingleton<ApiClient>(() => ApiClientImpl(sl()));

  _registerFeatures();
}

void _registerFeatures() {
  _registerAppFeature();
  _registerAuthFeature();
  _registerLanguageFeature();
}

void _registerAppFeature() {
  // Data sources
  sl.registerLazySingleton<AppLocalDataSource>(
    () => AppLocalDataSourceImpl(sl()),
  );
  sl.registerLazySingleton<AppRemoteDataSource>(
    () => AppRemoteDataSourceImpl(sl()),
  );

  // Repository
  sl.registerLazySingleton<AppRepository>(
    () => AppRepositoryImpl(
      localDataSource: sl(),
      remoteDataSource: sl(),
      networkInfo: sl(),
    ),
  );

  // Use cases
  sl.registerLazySingleton(() => GetAppInfo(sl()));
  sl.registerLazySingleton(() => InitializeApp(sl()));

  // BLoC
  sl.registerFactory(() => AppBloc(
    getAppInfo: sl(),
    initializeApp: sl(),
  ));
}

void _registerAuthFeature() {
  // Data sources
  sl.registerLazySingleton<AuthLocalDataSource>(
    () => AuthLocalDataSourceImpl(
      sharedPreferences: sl(),
      secureStorage: sl(),
    ),
  );
  sl.registerLazySingleton<AuthRemoteDataSource>(
    () => AuthRemoteDataSourceImpl(sl()),
  );

  // Repository
  sl.registerLazySingleton<AuthRepository>(
    () => AuthRepositoryImpl(
      localDataSource: sl(),
      remoteDataSource: sl(),
      networkInfo: sl(),
    ),
  );

  // Use cases
  sl.registerLazySingleton(() => Login(sl()));
  sl.registerLazySingleton(() => Logout(sl()));
  sl.registerLazySingleton(() => Register(sl()));
  sl.registerLazySingleton(() => CheckAuthStatus(sl()));

  // BLoC
  sl.registerFactory(() => AuthBloc(
    login: sl(),
    logout: sl(),
    register: sl(),
    checkAuthStatus: sl(),
  ));
}

void _registerLanguageFeature() {
  // Data sources
  sl.registerLazySingleton<LanguageLocalDataSource>(
    () => LanguageLocalDataSourceImpl(sl()),
  );

  // Repository
  sl.registerLazySingleton<LanguageRepository>(
    () => LanguageRepositoryImpl(localDataSource: sl()),
  );

  // Use cases
  sl.registerLazySingleton(() => GetSavedLanguage(sl()));
  sl.registerLazySingleton(() => SaveLanguage(sl()));

  // BLoC
  sl.registerFactory(() => LanguageBloc(
    getSavedLanguage: sl(),
    saveLanguage: sl(),
  ));
}