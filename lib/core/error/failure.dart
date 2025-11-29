import 'package:equatable/equatable.dart';

/// فئة أساسية للأخطاء في التطبيق
abstract class Failure extends Equatable {
  final String message;
  final String? code;
  final dynamic error;

  const Failure({
    required this.message,
    this.code,
    this.error,
  });

  @override
  List<Object?> get props => [message, code, error];
}

/// أخطاء الشبكة
class NetworkFailure extends Failure {
  const NetworkFailure({
    required super.message,
    super.code,
    super.error,
  });
}

/// أخطاء الخادم
class ServerFailure extends Failure {
  const ServerFailure({
    required super.message,
    super.code,
    super.error,
  });
}

/// أخطاء المصادقة
class AuthFailure extends Failure {
  const AuthFailure({
    required super.message,
    super.code,
    super.error,
  });
}

/// أخطاء التحقق من صحة البيانات
class ValidationFailure extends Failure {
  final Map<String, List<String>>? fieldErrors;

  const ValidationFailure({
    required super.message,
    this.fieldErrors,
    super.code,
    super.error,
  });

  @override
  List<Object?> get props => [...super.props, fieldErrors];
}

/// أخطاء التخزين المحلي
class CacheFailure extends Failure {
  const CacheFailure({
    required super.message,
    super.code,
    super.error,
  });
}

/// أخطاء عامة
class GeneralFailure extends Failure {
  const GeneralFailure({
    required super.message,
    super.code,
    super.error,
  });
}

/// أخطاء عدم وجود البيانات
class NotFoundFailure extends Failure {
  const NotFoundFailure({
    required super.message,
    super.code,
    super.error,
  });
}

/// أخطاء الصلاحيات
class PermissionFailure extends Failure {
  const PermissionFailure({
    required super.message,
    super.code,
    super.error,
  });
}

/// أخطاء انتهاء صلاحية الجلسة
class SessionExpiredFailure extends Failure {
  const SessionExpiredFailure({
    required super.message,
    super.code,
    super.error,
  });
}

/// أخطاء اتصال قاعدة البيانات
class DatabaseFailure extends Failure {
  const DatabaseFailure({
    required super.message,
    super.code,
    super.error,
  });
}

/// أخطاء معالجة الملفات
class FileFailure extends Failure {
  const FileFailure({
    required super.message,
    super.code,
    super.error,
  });
}

/// أخطاء الدفع
class PaymentFailure extends Failure {
  const PaymentFailure({
    required super.message,
    super.code,
    super.error,
  });
}

/// فئة مساعدة لتحويل الأخطاء إلى Failures
class FailureHandler {
  static Failure handleError(dynamic error) {
    if (error is Failure) {
      return error;
    }

    if (error is Exception) {
      return _handleException(error);
    }

    return GeneralFailure(
      message: 'حدث خطأ غير متوقع',
      error: error,
    );
  }

  static Failure _handleException(Exception exception) {
    final String message = exception.toString();

    // Network exceptions
    if (message.contains('SocketException') ||
        message.contains('NetworkException') ||
        message.contains('Connection')) {
      return const NetworkFailure(
        message: 'لا يمكن الاتصال بالإنترنت',
        code: 'NETWORK_ERROR',
      );
    }

    // Timeout exceptions
    if (message.contains('TimeoutException')) {
      return const NetworkFailure(
        message: 'انتهت مهلة الاتصال',
        code: 'TIMEOUT_ERROR',
      );
    }

    // Format exceptions
    if (message.contains('FormatException')) {
      return const GeneralFailure(
        message: 'تنسيق البيانات غير صحيح',
        code: 'FORMAT_ERROR',
      );
    }

    return GeneralFailure(
      message: 'حدث خطأ غير متوقع',
      code: 'GENERAL_ERROR',
      error: exception,
    );
  }

  /// تحويل رمز الخطأ من الخادم إلى رسالة مناسبة
  static String getLocalizedMessage(String? code, String fallback) {
    switch (code) {
      case 'UNAUTHORIZED':
        return 'غير مصرح لك بالوصول';
      case 'FORBIDDEN':
        return 'ليس لديك صلاحية للقيام بهذا الإجراء';
      case 'NOT_FOUND':
        return 'العنصر المطلوب غير موجود';
      case 'VALIDATION_ERROR':
        return 'البيانات المدخلة غير صحيحة';
      case 'SERVER_ERROR':
        return 'خطأ في الخادم، يرجى المحاولة لاحقاً';
      case 'NETWORK_ERROR':
        return 'لا يمكن الاتصال بالإنترنت';
      case 'TIMEOUT_ERROR':
        return 'انتهت مهلة الاتصال';
      case 'TOKEN_EXPIRED':
        return 'انتهت صلاحية الجلسة، يرجى تسجيل الدخول مرة أخرى';
      case 'INVALID_CREDENTIALS':
        return 'اسم المستخدم أو كلمة المرور غير صحيحة';
      case 'EMAIL_EXISTS':
        return 'البريد الإلكتروني مستخدم من قبل';
      case 'WEAK_PASSWORD':
        return 'كلمة المرور ضعيفة جداً';
      case 'TOO_MANY_REQUESTS':
        return 'تم تجاوز الحد المسموح من المحاولات، يرجى المحاولة لاحقاً';
      default:
        return fallback;
    }
  }
}

/// نوع مخصص للنتائج التي قد تحتوي على خطأ أو نجاح
class Result<T> {
  final T? data;
  final Failure? failure;
  final bool isSuccess;

  const Result._({
    this.data,
    this.failure,
    required this.isSuccess,
  });

  factory Result.success(T data) {
    return Result._(
      data: data,
      isSuccess: true,
    );
  }

  factory Result.failure(Failure failure) {
    return Result._(
      failure: failure,
      isSuccess: false,
    );
  }

  /// تنفيذ دالة عند النجاح
  Result<R> map<R>(R Function(T data) mapper) {
    if (isSuccess && data != null) {
      try {
        return Result.success(mapper(data!));
      } catch (e) {
        return Result.failure(FailureHandler.handleError(e));
      }
    }
    return Result.failure(failure!);
  }

  /// تنفيذ دالة عند الفشل
  Result<T> onError(void Function(Failure failure) onError) {
    if (!isSuccess && failure != null) {
      onError(failure!);
    }
    return this;
  }

  /// الحصول على القيمة مع قيمة افتراضية
  T getOrElse(T defaultValue) {
    return isSuccess && data != null ? data! : defaultValue;
  }

  /// الحصول على القيمة أو طرح exception
  T getOrThrow() {
    if (isSuccess && data != null) {
      return data!;
    }
    throw failure ?? const GeneralFailure(message: 'Unknown error');
  }
}