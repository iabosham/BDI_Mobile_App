import 'package:equatable/equatable.dart';

import '../../domain/entities/language.dart';

abstract class LanguageEvent extends Equatable {
  const LanguageEvent();

  @override
  List<Object?> get props => [];
}

class LanguageLoadStarted extends LanguageEvent {
  const LanguageLoadStarted();
}

class LanguageChanged extends LanguageEvent {
  final Language language;

  const LanguageChanged({required this.language});

  @override
  List<Object?> get props => [language];
}

class LanguageToggleRequested extends LanguageEvent {
  const LanguageToggleRequested();
}