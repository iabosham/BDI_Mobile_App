import 'package:dartz/dartz.dart';

import '../../../../core/error/failure.dart';
import '../../domain/entities/language.dart';
import '../../domain/repositories/language_repository.dart';
import '../datasources/language_local_datasource.dart';
import '../models/language_model.dart';

class LanguageRepositoryImpl implements LanguageRepository {
  final LanguageLocalDataSource localDataSource;

  LanguageRepositoryImpl({required this.localDataSource});

  @override
  Future<Either<Failure, Language>> getSavedLanguage() async {
    try {
      final language = await localDataSource.getSavedLanguage();
      return Right(language);
    } catch (e) {
      return Left(CacheFailure(
        message: 'فشل في الحصول على اللغة المحفوظة',
        error: e,
      ));
    }
  }

  @override
  Future<Either<Failure, void>> saveLanguage(Language language) async {
    try {
      await localDataSource.saveLanguage(
        LanguageModel.fromEntity(language),
      );
      return const Right(null);
    } catch (e) {
      return Left(CacheFailure(
        message: 'فشل في حفظ اللغة',
        error: e,
      ));
    }
  }

  @override
  Future<Either<Failure, List<Language>>> getSupportedLanguages() async {
    try {
      final languages = await localDataSource.getSupportedLanguages();
      return Right(languages);
    } catch (e) {
      return Left(GeneralFailure(
        message: 'فشل في الحصول على اللغات المدعومة',
        error: e,
      ));
    }
  }
}

