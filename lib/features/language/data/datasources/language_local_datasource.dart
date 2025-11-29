import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../models/language_model.dart';

abstract class LanguageLocalDataSource {
  Future<LanguageModel> getSavedLanguage();
  Future<void> saveLanguage(LanguageModel language);
  Future<List<LanguageModel>> getSupportedLanguages();
}

class LanguageLocalDataSourceImpl implements LanguageLocalDataSource {
  final SharedPreferences sharedPreferences;

  static const String savedLanguageKey = 'saved_language';

  LanguageLocalDataSourceImpl(this.sharedPreferences);

  @override
  Future<LanguageModel> getSavedLanguage() async {
    final jsonString = sharedPreferences.getString(savedLanguageKey);

    if (jsonString != null) {
      return LanguageModel.fromJson(json.decode(jsonString));
    }

    // Default to Arabic if no language is saved
    return LanguageModel.supportedLanguageModels.first;
  }

  @override
  Future<void> saveLanguage(LanguageModel language) async {
    await sharedPreferences.setString(
      savedLanguageKey,
      json.encode(language.toJson()),
    );
  }

  @override
  Future<List<LanguageModel>> getSupportedLanguages() async {
    return LanguageModel.supportedLanguageModels;
  }
}