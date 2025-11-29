import 'package:equatable/equatable.dart';

import '../../../../core/error/failure.dart';
import '../../domain/entities/language.dart';

abstract class LanguageState extends Equatable {
  const LanguageState();

  @override
  List<Object?> get props => [];
}

class LanguageInitial extends LanguageState {
  const LanguageInitial();
}

class LanguageLoading extends LanguageState {
  const LanguageLoading();
}

class LanguageLoaded extends LanguageState {
  final Language currentLanguage;
  final List<Language> supportedLanguages;

  const LanguageLoaded({
    required this.currentLanguage,
    required this.supportedLanguages,
  });

  @override
  List<Object?> get props => [currentLanguage, supportedLanguages];
}

class LanguageError extends LanguageState {
  final Failure failure;

  const LanguageError({required this.failure});

  @override
  List<Object?> get props => [failure];
}