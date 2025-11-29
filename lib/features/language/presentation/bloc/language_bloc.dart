import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/entities/language.dart';
import '../../domain/usecases/get_saved_language.dart';
import '../../domain/usecases/save_language.dart';
import 'language_event.dart';
import 'language_state.dart';

class LanguageBloc extends Bloc<LanguageEvent, LanguageState> {
  final GetSavedLanguage getSavedLanguage;
  final SaveLanguage saveLanguage;

  LanguageBloc({
    required this.getSavedLanguage,
    required this.saveLanguage,
  }) : super(const LanguageInitial()) {
    on<LanguageLoadStarted>(_onLanguageLoadStarted);
    on<LanguageChanged>(_onLanguageChanged);
    on<LanguageToggleRequested>(_onLanguageToggleRequested);
  }

  Future<void> _onLanguageLoadStarted(
    LanguageLoadStarted event,
    Emitter<LanguageState> emit,
  ) async {
    emit(const LanguageLoading());

    final result = await getSavedLanguage.call();

    result.fold(
      (failure) => emit(LanguageError(failure: failure)),
      (currentLanguage) => emit(LanguageLoaded(
        currentLanguage: currentLanguage,
        supportedLanguages: Language.supportedLanguages,
      )),
    );
  }

  Future<void> _onLanguageChanged(
    LanguageChanged event,
    Emitter<LanguageState> emit,
  ) async {
    if (state is LanguageLoaded) {
      final currentState = state as LanguageLoaded;

      emit(LanguageLoaded(
        currentLanguage: event.language,
        supportedLanguages: currentState.supportedLanguages,
      ));

      final result = await saveLanguage.call(
        SaveLanguageParams(language: event.language),
      );

      result.fold(
        (failure) => emit(LanguageError(failure: failure)),
        (_) => null, // البقاء في الحالة الحالية
      );
    }
  }

  Future<void> _onLanguageToggleRequested(
    LanguageToggleRequested event,
    Emitter<LanguageState> emit,
  ) async {
    if (state is LanguageLoaded) {
      final currentState = state as LanguageLoaded;
      final currentLanguage = currentState.currentLanguage;

      // تبديل بين العربية والإنجليزية
      final newLanguage = currentLanguage.code == 'ar'
          ? Language.english
          : Language.arabic;

      add(LanguageChanged(language: newLanguage));
    }
  }
}