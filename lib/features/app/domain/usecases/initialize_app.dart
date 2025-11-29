import 'package:dartz/dartz.dart';

import '../../../../core/error/failure.dart';
import '../../../../core/usecases/usecase.dart';
import '../entities/app_info.dart';
import '../repositories/app_repository.dart';

class InitializeApp extends UseCaseNoParams<AppInitializationData> {
  final AppRepository repository;

  InitializeApp(this.repository);

  @override
  Future<Either<Failure, AppInitializationData>> call() async {
    return await repository.initializeApp();
  }
}