import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';

import '../../../../core/error/failure.dart';
import '../../../../core/network/network_info.dart';
import '../../domain/entities/app_info.dart';
import '../../domain/repositories/app_repository.dart';
import '../datasources/app_local_datasource.dart';
import '../datasources/app_remote_datasource.dart';

class AppRepositoryImpl implements AppRepository {
  final AppLocalDataSource localDataSource;
  final AppRemoteDataSource remoteDataSource;
  final NetworkInfo networkInfo;

  AppRepositoryImpl({
    required this.localDataSource,
    required this.remoteDataSource,
    required this.networkInfo,
  });

  @override
  Future<Either<Failure, AppInfo>> getAppInfo() async {
    try {
      if (await networkInfo.isConnected) {
        final appInfo = await remoteDataSource.getAppInfo();
        return Right(appInfo);
      } else {
        return const Left(NetworkFailure(
          message: 'لا يوجد اتصال بالإنترنت',
          code: 'NO_CONNECTION',
        ));
      }
    } on DioException catch (e) {
      return Left(_handleDioError(e));
    } catch (e) {
      return Left(GeneralFailure(
        message: 'فشل في الحصول على معلومات التطبيق',
        error: e,
      ));
    }
  }

  @override
  Future<Either<Failure, AppInitializationData>> initializeApp() async {
    try {
      final initData = await localDataSource.getInitializationData();

      // إذا كان هذا أول تشغيل، نعلم عليه كمكتمل
      if (initData.isFirstLaunch) {
        await localDataSource.setFirstLaunch(false);
      }

      return Right(initData);
    } catch (e) {
      return Left(GeneralFailure(
        message: 'فشل في تهيئة التطبيق',
        error: e,
      ));
    }
  }

  @override
  Future<Either<Failure, void>> setOnboardingCompleted(bool completed) async {
    try {
      await localDataSource.setOnboardingCompleted(completed);
      return const Right(null);
    } catch (e) {
      return Left(CacheFailure(
        message: 'فشل في حفظ حالة التعريف بالتطبيق',
        error: e,
      ));
    }
  }

  @override
  Future<Either<Failure, bool>> isFirstLaunch() async {
    try {
      final isFirst = await localDataSource.isFirstLaunch();
      return Right(isFirst);
    } catch (e) {
      return Left(CacheFailure(
        message: 'فشل في التحقق من أول تشغيل',
        error: e,
      ));
    }
  }

  @override
  Future<Either<Failure, void>> markFirstLaunchComplete() async {
    try {
      await localDataSource.setFirstLaunch(false);
      return const Right(null);
    } catch (e) {
      return Left(CacheFailure(
        message: 'فشل في تعليم أول تشغيل كمكتمل',
        error: e,
      ));
    }
  }

  Failure _handleDioError(DioException error) {
    switch (error.response?.statusCode) {
      case 503:
        return const ServerFailure(
          message: 'الخادم في وضع الصيانة',
          code: 'MAINTENANCE_MODE',
        );
      case 426:
        return const ServerFailure(
          message: 'يجب تحديث التطبيق',
          code: 'UPDATE_REQUIRED',
        );
      case 500:
      case 502:
      case 504:
        return const ServerFailure(
          message: 'خطأ في الخادم، يرجى المحاولة لاحقاً',
        );
      default:
        return const NetworkFailure(
          message: 'حدث خطأ في الشبكة',
        );
    }
  }
}