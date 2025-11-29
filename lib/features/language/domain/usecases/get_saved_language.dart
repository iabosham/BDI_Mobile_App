import 'package:dartz/dartz.dart';

import '../../../../core/error/failure.dart';
import '../../../../core/usecases/usecase.dart';
import '../entities/language.dart';
import '../repositories/language_repository.dart';

class GetSavedLanguage extends UseCaseNoParams<Language> {
  final LanguageRepository repository;

  GetSavedLanguage(this.repository);

  @override
  Future<Either<Failure, Language>> call() async {
    return await repository.getSavedLanguage();
  }
}