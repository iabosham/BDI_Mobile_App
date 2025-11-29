import 'package:dartz/dartz.dart';

import '../../../../core/error/failure.dart';
import '../entities/language.dart';

abstract class LanguageRepository {
  Future<Either<Failure, Language>> getSavedLanguage();
  Future<Either<Failure, void>> saveLanguage(Language language);
  Future<Either<Failure, List<Language>>> getSupportedLanguages();
}