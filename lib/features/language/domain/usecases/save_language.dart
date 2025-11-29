import 'package:dartz/dartz.dart';

import '../../../../core/error/failure.dart';
import '../../../../core/usecases/usecase.dart';
import '../entities/language.dart';
import '../repositories/language_repository.dart';

class SaveLanguage extends UseCase<void, SaveLanguageParams> {
  final LanguageRepository repository;

  SaveLanguage(this.repository);

  @override
  Future<Either<Failure, void>> call(SaveLanguageParams params) async {
    return await repository.saveLanguage(params.language);
  }
}

class SaveLanguageParams {
  final Language language;

  SaveLanguageParams({required this.language});
}