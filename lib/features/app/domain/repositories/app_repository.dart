import 'package:dartz/dartz.dart';

import '../../../../core/error/failure.dart';
import '../entities/app_info.dart';

abstract class AppRepository {
  Future<Either<Failure, AppInfo>> getAppInfo();
  Future<Either<Failure, AppInitializationData>> initializeApp();
  Future<Either<Failure, void>> setOnboardingCompleted(bool completed);
  Future<Either<Failure, bool>> isFirstLaunch();
  Future<Either<Failure, void>> markFirstLaunchComplete();
}