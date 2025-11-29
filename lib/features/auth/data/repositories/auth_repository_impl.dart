import 'dart:async';

import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';

import '../../../../core/error/failure.dart';
import '../../../../core/network/network_info.dart';
import '../../domain/entities/user.dart';
import '../../domain/entities/auth_credentials.dart';
import '../../domain/repositories/auth_repository.dart';
import '../datasources/auth_local_datasource.dart';
import '../datasources/auth_remote_datasource.dart';
import '../models/user_model.dart';
import '../models/auth_token_model.dart';

class AuthRepositoryImpl implements AuthRepository {
  final AuthRemoteDataSource remoteDataSource;
  final AuthLocalDataSource localDataSource;
  final NetworkInfo networkInfo;

  final StreamController<User?> _userController = StreamController<User?>.broadcast();

  AuthRepositoryImpl({
    required this.remoteDataSource,
    required this.localDataSource,
    required this.networkInfo,
  });

  @override
  Stream<User?> get userChanges => _userController.stream;

  @override
  Future<Either<Failure, User>> login(AuthCredentials credentials) async {
    try {
      if (!await networkInfo.isConnected) {
        return const Left(NetworkFailure(
          message: 'لا يوجد اتصال بالإنترنت',
          code: 'NO_CONNECTION',
        ));
      }

      final user = await remoteDataSource.login(credentials);
      await localDataSource.cacheUser(user);

      _userController.add(user);
      return Right(user);
    } on DioException catch (e) {
      return Left(_handleDioError(e));
    } catch (e) {
      return Left(GeneralFailure(
        message: 'حدث خطأ غير متوقع',
        error: e,
      ));
    }
  }

  @override
  Future<Either<Failure, User>> loginWithGoogle() async {
    try {
      if (!await networkInfo.isConnected) {
        return const Left(NetworkFailure(
          message: 'لا يوجد اتصال بالإنترنت',
          code: 'NO_CONNECTION',
        ));
      }

      // في التطبيق الحقيقي، يجب الحصول على Google ID Token هنا
      final googleToken = 'google_token_here';
      final user = await remoteDataSource.loginWithGoogle(googleToken);
      await localDataSource.cacheUser(user);

      _userController.add(user);
      return Right(user);
    } catch (e) {
      return Left(AuthFailure(
        message: 'فشل تسجيل الدخول بـ Google',
        error: e,
      ));
    }
  }

  @override
  Future<Either<Failure, User>> loginWithApple() async {
    try {
      if (!await networkInfo.isConnected) {
        return const Left(NetworkFailure(
          message: 'لا يوجد اتصال بالإنترنت',
          code: 'NO_CONNECTION',
        ));
      }

      // في التطبيق الحقيقي، يجب الحصول على Apple ID Token هنا
      final appleToken = 'apple_token_here';
      final user = await remoteDataSource.loginWithApple(appleToken);
      await localDataSource.cacheUser(user);

      _userController.add(user);
      return Right(user);
    } catch (e) {
      return Left(AuthFailure(
        message: 'فشل تسجيل الدخول بـ Apple',
        error: e,
      ));
    }
  }

  @override
  Future<Either<Failure, User>> register(RegisterCredentials credentials) async {
    try {
      if (!await networkInfo.isConnected) {
        return const Left(NetworkFailure(
          message: 'لا يوجد اتصال بالإنترنت',
          code: 'NO_CONNECTION',
        ));
      }

      final user = await remoteDataSource.register(credentials);
      await localDataSource.cacheUser(user);

      _userController.add(user);
      return Right(user);
    } on DioException catch (e) {
      return Left(_handleDioError(e));
    } catch (e) {
      return Left(GeneralFailure(
        message: 'حدث خطأ غير متوقع',
        error: e,
      ));
    }
  }

  @override
  Future<Either<Failure, void>> logout() async {
    try {
      if (await networkInfo.isConnected) {
        await remoteDataSource.logout();
      }

      await localDataSource.clearUserCache();
      await localDataSource.clearAuthToken();

      _userController.add(null);
      return const Right(null);
    } catch (e) {
      // حتى لو فشلت العملية على الخادم، نقوم بتنظيف البيانات المحلية
      await localDataSource.clearUserCache();
      await localDataSource.clearAuthToken();
      _userController.add(null);

      return const Right(null);
    }
  }

  @override
  Future<Either<Failure, User?>> getCurrentUser() async {
    try {
      final cachedUser = await localDataSource.getCachedUser();

      if (cachedUser != null && await networkInfo.isConnected) {
        try {
          // محاولة تحديث بيانات المستخدم من الخادم
          final updatedUser = await remoteDataSource.getCurrentUser();
          await localDataSource.cacheUser(updatedUser);
          return Right(updatedUser);
        } catch (e) {
          // في حالة فشل الحصول على البيانات من الخادم، نعيد البيانات المحفوظة محلياً
          return Right(cachedUser);
        }
      }

      return Right(cachedUser);
    } catch (e) {
      return Left(GeneralFailure(
        message: 'فشل في الحصول على بيانات المستخدم',
        error: e,
      ));
    }
  }

  @override
  Future<Either<Failure, bool>> isLoggedIn() async {
    try {
      return Right(await localDataSource.isLoggedIn());
    } catch (e) {
      return Left(GeneralFailure(
        message: 'فشل في التحقق من حالة تسجيل الدخول',
        error: e,
      ));
    }
  }

  @override
  Future<Either<Failure, void>> forgotPassword(String email) async {
    try {
      if (!await networkInfo.isConnected) {
        return const Left(NetworkFailure(
          message: 'لا يوجد اتصال بالإنترنت',
          code: 'NO_CONNECTION',
        ));
      }

      await remoteDataSource.forgotPassword(email);
      return const Right(null);
    } on DioException catch (e) {
      return Left(_handleDioError(e));
    } catch (e) {
      return Left(GeneralFailure(
        message: 'حدث خطأ غير متوقع',
        error: e,
      ));
    }
  }

  @override
  Future<Either<Failure, void>> resetPassword(String token, String newPassword) async {
    try {
      if (!await networkInfo.isConnected) {
        return const Left(NetworkFailure(
          message: 'لا يوجد اتصال بالإنترنت',
          code: 'NO_CONNECTION',
        ));
      }

      await remoteDataSource.resetPassword(token, newPassword);
      return const Right(null);
    } on DioException catch (e) {
      return Left(_handleDioError(e));
    } catch (e) {
      return Left(GeneralFailure(
        message: 'حدث خطأ غير متوقع',
        error: e,
      ));
    }
  }

  @override
  Future<Either<Failure, void>> verifyEmail(String token) async {
    try {
      if (!await networkInfo.isConnected) {
        return const Left(NetworkFailure(
          message: 'لا يوجد اتصال بالإنترنت',
          code: 'NO_CONNECTION',
        ));
      }

      await remoteDataSource.verifyEmail(token);
      return const Right(null);
    } on DioException catch (e) {
      return Left(_handleDioError(e));
    } catch (e) {
      return Left(GeneralFailure(
        message: 'حدث خطأ غير متوقع',
        error: e,
      ));
    }
  }

  @override
  Future<Either<Failure, void>> resendEmailVerification() async {
    try {
      if (!await networkInfo.isConnected) {
        return const Left(NetworkFailure(
          message: 'لا يوجد اتصال بالإنترنت',
          code: 'NO_CONNECTION',
        ));
      }

      await remoteDataSource.resendEmailVerification();
      return const Right(null);
    } on DioException catch (e) {
      return Left(_handleDioError(e));
    } catch (e) {
      return Left(GeneralFailure(
        message: 'حدث خطأ غير متوقع',
        error: e,
      ));
    }
  }

  @override
  Future<Either<Failure, User>> updateProfile({
    String? name,
    String? phone,
    String? avatar,
  }) async {
    try {
      if (!await networkInfo.isConnected) {
        return const Left(NetworkFailure(
          message: 'لا يوجد اتصال بالإنترنت',
          code: 'NO_CONNECTION',
        ));
      }

      final data = <String, dynamic>{};
      if (name != null) data['name'] = name;
      if (phone != null) data['phone'] = phone;
      if (avatar != null) data['avatar'] = avatar;

      final updatedUser = await remoteDataSource.updateProfile(data);
      await localDataSource.cacheUser(updatedUser);

      _userController.add(updatedUser);
      return Right(updatedUser);
    } on DioException catch (e) {
      return Left(_handleDioError(e));
    } catch (e) {
      return Left(GeneralFailure(
        message: 'حدث خطأ غير متوقع',
        error: e,
      ));
    }
  }

  @override
  Future<Either<Failure, void>> changePassword(
    String currentPassword,
    String newPassword,
  ) async {
    try {
      if (!await networkInfo.isConnected) {
        return const Left(NetworkFailure(
          message: 'لا يوجد اتصال بالإنترنت',
          code: 'NO_CONNECTION',
        ));
      }

      await remoteDataSource.changePassword(currentPassword, newPassword);
      return const Right(null);
    } on DioException catch (e) {
      return Left(_handleDioError(e));
    } catch (e) {
      return Left(GeneralFailure(
        message: 'حدث خطأ غير متوقع',
        error: e,
      ));
    }
  }

  @override
  Future<Either<Failure, void>> deleteAccount() async {
    try {
      if (!await networkInfo.isConnected) {
        return const Left(NetworkFailure(
          message: 'لا يوجد اتصال بالإنترنت',
          code: 'NO_CONNECTION',
        ));
      }

      await remoteDataSource.deleteAccount();
      await localDataSource.clearUserCache();
      await localDataSource.clearAuthToken();

      _userController.add(null);
      return const Right(null);
    } on DioException catch (e) {
      return Left(_handleDioError(e));
    } catch (e) {
      return Left(GeneralFailure(
        message: 'حدث خطأ غير متوقع',
        error: e,
      ));
    }
  }

  @override
  Future<Either<Failure, AuthToken>> refreshToken() async {
    try {
      final currentToken = await localDataSource.getAuthToken();
      if (currentToken == null) {
        return const Left(AuthFailure(
          message: 'لا يوجد رمز مصادقة',
          code: 'NO_TOKEN',
        ));
      }

      final newToken = await remoteDataSource.refreshToken(currentToken.refreshToken);
      await localDataSource.saveAuthToken(newToken);

      return Right(newToken);
    } on DioException catch (e) {
      return Left(_handleDioError(e));
    } catch (e) {
      return Left(GeneralFailure(
        message: 'حدث خطأ غير متوقع',
        error: e,
      ));
    }
  }

  Failure _handleDioError(DioException error) {
    switch (error.response?.statusCode) {
      case 400:
        return const ValidationFailure(message: 'البيانات المدخلة غير صحيحة');
      case 401:
        return const AuthFailure(message: 'غير مصرح لك بالوصول');
      case 403:
        return const AuthFailure(message: 'ليس لديك صلاحية للقيام بهذا الإجراء');
      case 422:
        return ValidationFailure(
          message: 'البيانات المدخلة غير صحيحة',
          fieldErrors: _extractFieldErrors(error.response?.data),
        );
      case 500:
      case 502:
      case 503:
        return const ServerFailure(message: 'خطأ في الخادم، يرجى المحاولة لاحقاً');
      default:
        return const NetworkFailure(message: 'حدث خطأ في الشبكة');
    }
  }

  Map<String, List<String>>? _extractFieldErrors(dynamic responseData) {
    if (responseData is Map<String, dynamic> && responseData['errors'] != null) {
      final errors = responseData['errors'] as Map<String, dynamic>;
      final fieldErrors = <String, List<String>>{};

      errors.forEach((key, value) {
        if (value is List) {
          fieldErrors[key] = value.cast<String>();
        } else if (value is String) {
          fieldErrors[key] = [value];
        }
      });

      return fieldErrors;
    }
    return null;
  }

  void dispose() {
    _userController.close();
  }
}