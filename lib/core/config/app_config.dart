import 'dart:io';
import 'package:flutter/foundation.dart';
import 'package:shared_preferences.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:device_info_plus/device_info_plus.dart';

/// إدارة إعدادات التطبيق والبيئة
class AppConfig {
  static late AppConfig _instance;
  static AppConfig get instance => _instance;

  // معلومات التطبيق
  late final String appName;
  late final String version;
  late final String buildNumber;

  // معلومات الجهاز
  late final String deviceId;
  late final String platform;
  late final String osVersion;

  // إعدادات API
  late final String baseUrl;
  late final String apiVersion;
  late final Map<String, String> headers;

  // إعدادات البيئة
  late final AppEnvironment environment;
  late final bool isDebugMode;

  // مفاتيح الخدمات الخارجية
  late final String paymobApiKey;
  late final String fawryMerchantCode;
  late final String googleMapsApiKey;

  // إعدادات Firebase
  late final String firebaseProjectId;

  AppConfig._();

  /// تهيئة الإعدادات
  static Future<void> initialize() async {
    _instance = AppConfig._();
    await _instance._loadConfig();
  }

  Future<void> _loadConfig() async {
    // تحميل معلومات التطبيق
    final packageInfo = await PackageInfo.fromPlatform();
    appName = packageInfo.appName;
    version = packageInfo.version;
    buildNumber = packageInfo.buildNumber;

    // تحميل معلومات الجهاز
    await _loadDeviceInfo();

    // تحديد البيئة
    environment = _determineEnvironment();
    isDebugMode = kDebugMode;

    // إعداد API
    _configureApi();

    // تحميل مفاتيح الخدمات
    _loadServiceKeys();
  }

  Future<void> _loadDeviceInfo() async {
    final deviceInfo = DeviceInfoPlugin();

    if (Platform.isAndroid) {
      final androidInfo = await deviceInfo.androidInfo;
      platform = 'android';
      deviceId = androidInfo.id;
      osVersion = 'Android ${androidInfo.version.release}';
    } else if (Platform.isIOS) {
      final iosInfo = await deviceInfo.iosInfo;
      platform = 'ios';
      deviceId = iosInfo.identifierForVendor ?? 'unknown';
      osVersion = 'iOS ${iosInfo.systemVersion}';
    } else {
      platform = 'unknown';
      deviceId = 'unknown';
      osVersion = 'unknown';
    }
  }

  AppEnvironment _determineEnvironment() {
    if (kDebugMode) return AppEnvironment.development;

    // يمكن تحديد البيئة بناءً على Build Configuration أو متغيرات البيئة
    const envString = String.fromEnvironment('ENVIRONMENT', defaultValue: 'production');

    switch (envString) {
      case 'development':
        return AppEnvironment.development;
      case 'staging':
        return AppEnvironment.staging;
      case 'production':
      default:
        return AppEnvironment.production;
    }
  }

  void _configureApi() {
    switch (environment) {
      case AppEnvironment.development:
        baseUrl = 'https://api-dev.bdinstitute.net';
        break;
      case AppEnvironment.staging:
        baseUrl = 'https://api-staging.bdinstitute.net';
        break;
      case AppEnvironment.production:
        baseUrl = 'https://api.bdinstitute.net';
        break;
    }

    apiVersion = 'v1';

    headers = {
      'Content-Type': 'application/json',
      'Accept': 'application/json',
      'X-App-Version': version,
      'X-App-Platform': platform,
      'X-App-Build': buildNumber,
    };
  }

  void _loadServiceKeys() {
    // في التطبيق الحقيقي، يجب تحميل هذه المفاتيح من مكان آمن
    // مثل Android Keystore أو iOS Keychain

    switch (environment) {
      case AppEnvironment.development:
        paymobApiKey = 'dev_paymob_key';
        fawryMerchantCode = 'dev_fawry_merchant';
        googleMapsApiKey = 'dev_google_maps_key';
        firebaseProjectId = 'bdi-app-dev';
        break;

      case AppEnvironment.staging:
        paymobApiKey = 'staging_paymob_key';
        fawryMerchantCode = 'staging_fawry_merchant';
        googleMapsApiKey = 'staging_google_maps_key';
        firebaseProjectId = 'bdi-app-staging';
        break;

      case AppEnvironment.production:
        paymobApiKey = 'prod_paymob_key';
        fawryMerchantCode = 'prod_fawry_merchant';
        googleMapsApiKey = 'prod_google_maps_key';
        firebaseProjectId = 'bdi-app-prod';
        break;
    }
  }

  /// URL كامل لـ API
  String get fullApiUrl => '$baseUrl/$apiVersion';

  /// هل التطبيق في وضع التطوير؟
  bool get isDevelopment => environment == AppEnvironment.development;

  /// هل التطبيق في وضع الإنتاج؟
  bool get isProduction => environment == AppEnvironment.production;
}

/// بيئات التطبيق المختلفة
enum AppEnvironment {
  development,
  staging,
  production,
}

/// إدارة الإعدادات المحفوظة محلياً
class UserPreferences {
  static late SharedPreferences _prefs;

  static Future<void> initialize() async {
    _prefs = await SharedPreferences.getInstance();
  }

  // مفاتيح الإعدادات
  static const String _keyLanguage = 'language';
  static const String _keyThemeMode = 'theme_mode';
  static const String _keyNotificationsEnabled = 'notifications_enabled';
  static const String _keyBiometricEnabled = 'biometric_enabled';
  static const String _keyAutoDownload = 'auto_download';
  static const String _keyVideoQuality = 'video_quality';
  static const String _keyOnboardingCompleted = 'onboarding_completed';
  static const String _keyLastSyncTime = 'last_sync_time';

  // اللغة
  static String get language => _prefs.getString(_keyLanguage) ?? 'ar';
  static Future<void> setLanguage(String language) async {
    await _prefs.setString(_keyLanguage, language);
  }

  // الثيم
  static String get themeMode => _prefs.getString(_keyThemeMode) ?? 'light';
  static Future<void> setThemeMode(String mode) async {
    await _prefs.setString(_keyThemeMode, mode);
  }

  // الإشعارات
  static bool get notificationsEnabled => _prefs.getBool(_keyNotificationsEnabled) ?? true;
  static Future<void> setNotificationsEnabled(bool enabled) async {
    await _prefs.setBool(_keyNotificationsEnabled, enabled);
  }

  // المصادقة البيومترية
  static bool get biometricEnabled => _prefs.getBool(_keyBiometricEnabled) ?? false;
  static Future<void> setBiometricEnabled(bool enabled) async {
    await _prefs.setBool(_keyBiometricEnabled, enabled);
  }

  // التحميل التلقائي
  static bool get autoDownload => _prefs.getBool(_keyAutoDownload) ?? false;
  static Future<void> setAutoDownload(bool enabled) async {
    await _prefs.setBool(_keyAutoDownload, enabled);
  }

  // جودة الفيديو
  static String get videoQuality => _prefs.getString(_keyVideoQuality) ?? '720p';
  static Future<void> setVideoQuality(String quality) async {
    await _prefs.setString(_keyVideoQuality, quality);
  }

  // إنهاء التعريف بالتطبيق
  static bool get onboardingCompleted => _prefs.getBool(_keyOnboardingCompleted) ?? false;
  static Future<void> setOnboardingCompleted(bool completed) async {
    await _prefs.setBool(_keyOnboardingCompleted, completed);
  }

  // آخر وقت مزامنة
  static DateTime? get lastSyncTime {
    final timestamp = _prefs.getInt(_keyLastSyncTime);
    return timestamp != null ? DateTime.fromMillisecondsSinceEpoch(timestamp) : null;
  }

  static Future<void> setLastSyncTime(DateTime time) async {
    await _prefs.setInt(_keyLastSyncTime, time.millisecondsSinceEpoch);
  }

  /// مسح جميع الإعدادات
  static Future<void> clear() async {
    await _prefs.clear();
  }

  /// إعدادات مخصصة
  static T? getValue<T>(String key) {
    if (T == String) return _prefs.getString(key) as T?;
    if (T == bool) return _prefs.getBool(key) as T?;
    if (T == int) return _prefs.getInt(key) as T?;
    if (T == double) return _prefs.getDouble(key) as T?;
    return null;
  }

  static Future<void> setValue<T>(String key, T value) async {
    if (T == String) await _prefs.setString(key, value as String);
    if (T == bool) await _prefs.setBool(key, value as bool);
    if (T == int) await _prefs.setInt(key, value as int);
    if (T == double) await _prefs.setDouble(key, value as double);
  }
}

/// الثوابت المستخدمة في التطبيق
class AppConstants {
  // حدود التطبيق
  static const int maxRetryAttempts = 3;
  static const Duration requestTimeout = Duration(seconds: 30);
  static const Duration cacheExpiry = Duration(hours: 24);

  // قيود الملفات
  static const int maxFileSize = 50 * 1024 * 1024; // 50 MB
  static const List<String> supportedImageTypes = ['jpg', 'jpeg', 'png', 'gif'];
  static const List<String> supportedVideoTypes = ['mp4', 'mov', 'avi'];

  // إعدادات الفيديو
  static const Map<String, String> videoQualityOptions = {
    '1080p': 'عالية الجودة',
    '720p': 'جودة متوسطة',
    '480p': 'جودة منخفضة',
    '360p': 'توفير البيانات',
  };

  // الألوان المخصصة
  static const Map<String, int> brandColors = {
    'primary': 0xFF1E40AF,
    'secondary': 0xFF059669,
    'success': 0xFF10B981,
    'warning': 0xFFF59E0B,
    'error': 0xDC2626,
    'info': 0xFF3B82F6,
  };

  // URLs مهمة
  static const String websiteUrl = 'https://bdinstitute.net';
  static const String supportEmail = 'support@bdinstitute.net';
  static const String whatsappNumber = '+201001234567';
  static const String linkedinUrl = 'https://linkedin.com/company/bd-institute';

  // شروط وسياسات
  static const String termsOfServiceUrl = '$websiteUrl/terms';
  static const String privacyPolicyUrl = '$websiteUrl/privacy';
  static const String cookiePolicyUrl = '$websiteUrl/cookies';
}

/// فئات الأخطاء المخصصة
class AppException implements Exception {
  final String message;
  final String? code;
  final dynamic originalException;

  const AppException({
    required this.message,
    this.code,
    this.originalException,
  });

  @override
  String toString() => 'AppException: $message${code != null ? ' ($code)' : ''}';
}

class NetworkException extends AppException {
  const NetworkException({
    required super.message,
    super.code,
    super.originalException,
  });
}

class AuthenticationException extends AppException {
  const AuthenticationException({
    required super.message,
    super.code,
    super.originalException,
  });
}

class ValidationException extends AppException {
  final Map<String, List<String>>? fieldErrors;

  const ValidationException({
    required super.message,
    this.fieldErrors,
    super.code,
    super.originalException,
  });
}