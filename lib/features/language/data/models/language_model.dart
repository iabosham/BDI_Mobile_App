import '../../domain/entities/language.dart';

class LanguageModel extends Language {
  const LanguageModel({
    required super.code,
    required super.name,
    required super.nativeName,
    required super.flag,
    required super.isRtl,
  });

  factory LanguageModel.fromJson(Map<String, dynamic> json) {
    return LanguageModel(
      code: json['code'],
      name: json['name'],
      nativeName: json['native_name'],
      flag: json['flag'],
      isRtl: json['is_rtl'] ?? false,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'code': code,
      'name': name,
      'native_name': nativeName,
      'flag': flag,
      'is_rtl': isRtl,
    };
  }

  factory LanguageModel.fromEntity(Language language) {
    return LanguageModel(
      code: language.code,
      name: language.name,
      nativeName: language.nativeName,
      flag: language.flag,
      isRtl: language.isRtl,
    );
  }

  static const supportedLanguageModels = [
    LanguageModel(
      code: 'ar',
      name: 'Arabic',
      nativeName: 'العربية',
      flag: '🇸🇦',
      isRtl: true,
    ),
    LanguageModel(
      code: 'en',
      name: 'English',
      nativeName: 'English',
      flag: '🇺🇸',
      isRtl: false,
    ),
  ];
}