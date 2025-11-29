import 'package:dartz/dartz.dart';

import '../../../../core/error/failure.dart';
import '../entities/user.dart';
import '../entities/auth_credentials.dart';

abstract class AuthRepository {
  Future<Either<Failure, User>> login(AuthCredentials credentials);
  Future<Either<Failure, User>> loginWithGoogle();
  Future<Either<Failure, User>> loginWithApple();
  Future<Either<Failure, User>> register(RegisterCredentials credentials);
  Future<Either<Failure, void>> logout();
  Future<Either<Failure, User?>> getCurrentUser();
  Future<Either<Failure, bool>> isLoggedIn();
  Future<Either<Failure, void>> forgotPassword(String email);
  Future<Either<Failure, void>> resetPassword(String token, String newPassword);
  Future<Either<Failure, void>> verifyEmail(String token);
  Future<Either<Failure, void>> resendEmailVerification();
  Future<Either<Failure, User>> updateProfile({
    String? name,
    String? phone,
    String? avatar,
  });
  Future<Either<Failure, void>> changePassword(
    String currentPassword,
    String newPassword,
  );
  Future<Either<Failure, void>> deleteAccount();
  Future<Either<Failure, AuthToken>> refreshToken();

  Stream<User?> get userChanges;
}