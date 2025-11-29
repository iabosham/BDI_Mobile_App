import 'package:equatable/equatable.dart';

class Language extends Equatable {
  final String code;
  final String name;
  final String nativeName;
  final String flag;
  final bool isRtl;

  const Language({
    required this.code,
    required this.name,
    required this.nativeName,
    required this.flag,
    required this.isRtl,
  });

  static const arabic = Language(
    code: 'ar',
    name: 'Arabic',
    nativeName: 'العربية',
    flag: '🇸🇦',
    isRtl: true,
  );

  static const english = Language(
    code: 'en',
    name: 'English',
    nativeName: 'English',
    flag: '🇺🇸',
    isRtl: false,
  );

  static const supportedLanguages = [arabic, english];

  @override
  List<Object?> get props => [code, name, nativeName, flag, isRtl];
}