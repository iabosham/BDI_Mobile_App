import 'package:dartz/dartz.dart';

import '../../../../core/error/failure.dart';
import '../../../../core/usecases/usecase.dart';
import '../entities/app_info.dart';
import '../repositories/app_repository.dart';

class GetAppInfo extends UseCaseNoParams<AppInfo> {
  final AppRepository repository;

  GetAppInfo(this.repository);

  @override
  Future<Either<Failure, AppInfo>> call() async {
    return await repository.getAppInfo();
  }
}