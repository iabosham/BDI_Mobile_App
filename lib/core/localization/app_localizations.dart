import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// نظام الترجمة المتقدم لتطبيق BDI
class AppLocalizations {
  static const String _keyLanguage = 'app_language';
  static const String _keyIsFirstTime = 'is_first_time_language';

  /// اللغات المدعومة في التطبيق
  static const List<LocaleData> supportedLocales = [
    LocaleData(
      locale: Locale('ar', 'SA'),
      name: 'العربية',
      nativeName: 'العربية',
      flag: '🇸🇦',
      textDirection: TextDirection.rtl,
      fontFamily: 'Cairo',
    ),
    LocaleData(
      locale: Locale('en', 'US'),
      name: 'English',
      nativeName: 'English',
      flag: '🇺🇸',
      textDirection: TextDirection.ltr,
      fontFamily: 'Inter',
    ),
  ];

  /// الحصول على اللغة الحالية
  static Future<Locale> getCurrentLocale() async {
    final prefs = await SharedPreferences.getInstance();
    final languageCode = prefs.getString(_keyLanguage);

    if (languageCode == null) {
      // إذا لم يتم تحديد اللغة من قبل، استخدم لغة النظام أو العربية كافتراضي
      return _getSystemLocale();
    }

    return Locale(languageCode);
  }

  /// تحديد اللغة
  static Future<void> setLocale(Locale locale) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_keyLanguage, locale.languageCode);
  }

  /// التحقق من كونها المرة الأولى لاختيار اللغة
  static Future<bool> isFirstTimeLanguageSelection() async {
    final prefs = await SharedPreferences.getInstance();
    return !prefs.getBool(_keyIsFirstTime, false);
  }

  /// تحديد أن المستخدم قد اختار اللغة
  static Future<void> markLanguageSelected() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_keyIsFirstTime, true);
  }

  /// الحصول على بيانات اللغة الحالية
  static LocaleData getLocaleData(Locale locale) {
    return supportedLocales.firstWhere(
      (localeData) => localeData.locale.languageCode == locale.languageCode,
      orElse: () => supportedLocales.first,
    );
  }

  /// الحصول على لغة النظام
  static Locale _getSystemLocale() {
    final systemLocale = WidgetsBinding.instance.window.locale;

    // التحقق من دعم لغة النظام
    for (final supportedLocale in supportedLocales) {
      if (supportedLocale.locale.languageCode == systemLocale.languageCode) {
        return supportedLocale.locale;
      }
    }

    // إرجاع العربية كافتراضي
    return supportedLocales.first.locale;
  }

  /// تبديل اللغة
  static Future<Locale> toggleLanguage(Locale currentLocale) async {
    final newLocale = currentLocale.languageCode == 'ar'
        ? Locale('en', 'US')
        : Locale('ar', 'SA');

    await setLocale(newLocale);
    return newLocale;
  }
}

/// بيانات اللغة
class LocaleData {
  final Locale locale;
  final String name;
  final String nativeName;
  final String flag;
  final TextDirection textDirection;
  final String fontFamily;

  const LocaleData({
    required this.locale,
    required this.name,
    required this.nativeName,
    required this.flag,
    required this.textDirection,
    required this.fontFamily,
  });
}

/// مزودات الترجمة المخصصة
class BDILocalizationsDelegate extends LocalizationsDelegate<BDILocalizations> {
  const BDILocalizationsDelegate();

  @override
  bool isSupported(Locale locale) {
    return AppLocalizations.supportedLocales
        .any((localeData) => localeData.locale.languageCode == locale.languageCode);
  }

  @override
  Future<BDILocalizations> load(Locale locale) async {
    final localizations = BDILocalizations(locale);
    await localizations.load();
    return localizations;
  }

  @override
  bool shouldReload(BDILocalizationsDelegate old) => false;
}

/// نظام الترجمة الأساسي
class BDILocalizations {
  final Locale locale;
  late Map<String, dynamic> _localizedStrings;

  BDILocalizations(this.locale);

  /// الحصول على النص المترجم
  String translate(String key, {Map<String, String>? arguments}) {
    String text = _getTranslation(key) ?? key;

    // استبدال المتغيرات إن وجدت
    if (arguments != null) {
      arguments.forEach((key, value) {
        text = text.replaceAll('{$key}', value);
      });
    }

    return text;
  }

  /// الحصول على النص المترجم للجمع والمفرد
  String translatePlural(String key, int count, {Map<String, String>? arguments}) {
    String pluralKey;

    if (locale.languageCode == 'ar') {
      // قواعد العربية للجمع
      if (count == 0) {
        pluralKey = '${key}_zero';
      } else if (count == 1) {
        pluralKey = '${key}_one';
      } else if (count == 2) {
        pluralKey = '${key}_two';
      } else if (count >= 3 && count <= 10) {
        pluralKey = '${key}_few';
      } else {
        pluralKey = '${key}_many';
      }
    } else {
      // قواعد الإنجليزية للجمع
      pluralKey = count == 1 ? '${key}_one' : '${key}_other';
    }

    String text = _getTranslation(pluralKey) ?? _getTranslation(key) ?? key;

    // إضافة العدد
    if (arguments == null) {
      arguments = {};
    }
    arguments['count'] = count.toString();

    return translate(text, arguments: arguments);
  }

  /// الحصول على النص حسب الجنس
  String translateGender(String key, String gender, {Map<String, String>? arguments}) {
    String genderKey = '${key}_$gender';
    String text = _getTranslation(genderKey) ?? _getTranslation(key) ?? key;
    return translate(text, arguments: arguments);
  }

  /// تحميل الترجمات
  Future<void> load() async {
    final String jsonString = await _loadJsonString();
    _localizedStrings = _parseJson(jsonString);
  }

  /// تحميل ملف JSON
  Future<String> _loadJsonString() async {
    return await DefaultAssetBundle.of(
      // سنحتاج لتمرير context هنا أو استخدام rootBundle
      WidgetsBinding.instance.renderView.flutterView.platformDispatcher.views.first as BuildContext
    ).loadString('assets/translations/${locale.languageCode}.json');
  }

  /// تحليل JSON
  Map<String, dynamic> _parseJson(String jsonString) {
    // هنا يمكن إضافة منطق معقد لتحليل JSON المتداخل
    final Map<String, dynamic> jsonMap = json.decode(jsonString);
    return _flattenMap(jsonMap);
  }

  /// تسطيح الخريطة المتداخلة
  Map<String, dynamic> _flattenMap(Map<String, dynamic> map, {String prefix = ''}) {
    final Map<String, dynamic> result = {};

    map.forEach((key, value) {
      final String newKey = prefix.isEmpty ? key : '$prefix.$key';

      if (value is Map<String, dynamic>) {
        result.addAll(_flattenMap(value, prefix: newKey));
      } else {
        result[newKey] = value;
      }
    });

    return result;
  }

  /// الحصول على الترجمة
  String? _getTranslation(String key) {
    final keys = key.split('.');
    dynamic current = _localizedStrings;

    for (String k in keys) {
      if (current is Map && current.containsKey(k)) {
        current = current[k];
      } else {
        return null;
      }
    }

    return current?.toString();
  }

  /// الحصول على الاتجاه النصي
  TextDirection get textDirection {
    return AppLocalizations.getLocaleData(locale).textDirection;
  }

  /// الحصول على عائلة الخط
  String get fontFamily {
    return AppLocalizations.getLocaleData(locale).fontFamily;
  }

  /// مساعد للحصول على الترجمات من السياق
  static BDILocalizations? of(BuildContext context) {
    return Localizations.of<BDILocalizations>(context, BDILocalizations);
  }
}

/// امتداد للسياق لسهولة الاستخدام
extension LocalizationContext on BuildContext {
  BDILocalizations? get loc => BDILocalizations.of(this);

  String tr(String key, {Map<String, String>? arguments}) {
    return loc?.translate(key, arguments: arguments) ?? key;
  }

  String trPlural(String key, int count, {Map<String, String>? arguments}) {
    return loc?.translatePlural(key, count, arguments: arguments) ?? key;
  }

  String trGender(String key, String gender, {Map<String, String>? arguments}) {
    return loc?.translateGender(key, gender, arguments: arguments) ?? key;
  }

  TextDirection get textDirection => loc?.textDirection ?? TextDirection.ltr;
  String get fontFamily => loc?.fontFamily ?? 'Inter';
}