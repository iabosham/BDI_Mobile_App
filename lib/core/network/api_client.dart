import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';

import '../config/app_config.dart';
import '../error/failure.dart';

/// واجهة لعميل API
abstract class ApiClient {
  Future<Response<T>> get<T>(
    String path, {
    Map<String, dynamic>? queryParameters,
    Map<String, String>? headers,
  });

  Future<Response<T>> post<T>(
    String path, {
    dynamic data,
    Map<String, dynamic>? queryParameters,
    Map<String, String>? headers,
  });

  Future<Response<T>> put<T>(
    String path, {
    dynamic data,
    Map<String, dynamic>? queryParameters,
    Map<String, String>? headers,
  });

  Future<Response<T>> patch<T>(
    String path, {
    dynamic data,
    Map<String, dynamic>? queryParameters,
    Map<String, String>? headers,
  });

  Future<Response<T>> delete<T>(
    String path, {
    dynamic data,
    Map<String, dynamic>? queryParameters,
    Map<String, String>? headers,
  });

  Future<Response<T>> upload<T>(
    String path,
    FormData formData, {
    Map<String, String>? headers,
    ProgressCallback? onSendProgress,
  });
}

class ApiClientImpl implements ApiClient {
  final Dio dio;
  String? _authToken;

  ApiClientImpl(this.dio) {
    _setupDio();
  }

  void _setupDio() {
    // Base configuration
    dio.options.baseUrl = AppConfig.instance.fullApiUrl;
    dio.options.connectTimeout = const Duration(seconds: 30);
    dio.options.receiveTimeout = const Duration(seconds: 30);
    dio.options.sendTimeout = const Duration(seconds: 30);

    // Default headers
    dio.options.headers.addAll(AppConfig.instance.headers);

    // Interceptors
    _setupInterceptors();
  }

  void _setupInterceptors() {
    // Request interceptor
    dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) {
          // Add auth token if available
          if (_authToken != null) {
            options.headers['Authorization'] = 'Bearer $_authToken';
          }

          // Add request ID for tracking
          options.headers['X-Request-ID'] = _generateRequestId();

          if (kDebugMode) {
            print('🌐 REQUEST[${options.method}] => PATH: ${options.path}');
            print('Headers: ${options.headers}');
            if (options.data != null) {
              print('Data: ${options.data}');
            }
          }

          handler.next(options);
        },
        onResponse: (response, handler) {
          if (kDebugMode) {
            print('✅ RESPONSE[${response.statusCode}] => PATH: ${response.requestOptions.path}');
            print('Data: ${response.data}');
          }
          handler.next(response);
        },
        onError: (error, handler) {
          if (kDebugMode) {
            print('❌ ERROR[${error.response?.statusCode}] => PATH: ${error.requestOptions.path}');
            print('Error: ${error.message}');
            print('Response: ${error.response?.data}');
          }

          final failure = _handleDioError(error);
          handler.reject(
            DioException.badResponse(
              statusCode: error.response?.statusCode ?? 0,
              requestOptions: error.requestOptions,
              response: error.response,
            )..error = failure,
          );
        },
      ),
    );

    // Logging interceptor (only in debug mode)
    if (kDebugMode) {
      dio.interceptors.add(LogInterceptor(
        requestBody: true,
        responseBody: true,
        requestHeader: true,
        responseHeader: false,
        error: true,
      ));
    }
  }

  /// تعيين رمز المصادقة
  void setAuthToken(String? token) {
    _authToken = token;
  }

  /// إزالة رمز المصادقة
  void clearAuthToken() {
    _authToken = null;
  }

  @override
  Future<Response<T>> get<T>(
    String path, {
    Map<String, dynamic>? queryParameters,
    Map<String, String>? headers,
  }) async {
    try {
      return await dio.get<T>(
        path,
        queryParameters: queryParameters,
        options: Options(headers: headers),
      );
    } on DioException catch (e) {
      throw _handleDioError(e);
    } catch (e) {
      throw FailureHandler.handleError(e);
    }
  }

  @override
  Future<Response<T>> post<T>(
    String path, {
    dynamic data,
    Map<String, dynamic>? queryParameters,
    Map<String, String>? headers,
  }) async {
    try {
      return await dio.post<T>(
        path,
        data: data,
        queryParameters: queryParameters,
        options: Options(headers: headers),
      );
    } on DioException catch (e) {
      throw _handleDioError(e);
    } catch (e) {
      throw FailureHandler.handleError(e);
    }
  }

  @override
  Future<Response<T>> put<T>(
    String path, {
    dynamic data,
    Map<String, dynamic>? queryParameters,
    Map<String, String>? headers,
  }) async {
    try {
      return await dio.put<T>(
        path,
        data: data,
        queryParameters: queryParameters,
        options: Options(headers: headers),
      );
    } on DioException catch (e) {
      throw _handleDioError(e);
    } catch (e) {
      throw FailureHandler.handleError(e);
    }
  }

  @override
  Future<Response<T>> patch<T>(
    String path, {
    dynamic data,
    Map<String, dynamic>? queryParameters,
    Map<String, String>? headers,
  }) async {
    try {
      return await dio.patch<T>(
        path,
        data: data,
        queryParameters: queryParameters,
        options: Options(headers: headers),
      );
    } on DioException catch (e) {
      throw _handleDioError(e);
    } catch (e) {
      throw FailureHandler.handleError(e);
    }
  }

  @override
  Future<Response<T>> delete<T>(
    String path, {
    dynamic data,
    Map<String, dynamic>? queryParameters,
    Map<String, String>? headers,
  }) async {
    try {
      return await dio.delete<T>(
        path,
        data: data,
        queryParameters: queryParameters,
        options: Options(headers: headers),
      );
    } on DioException catch (e) {
      throw _handleDioError(e);
    } catch (e) {
      throw FailureHandler.handleError(e);
    }
  }

  @override
  Future<Response<T>> upload<T>(
    String path,
    FormData formData, {
    Map<String, String>? headers,
    ProgressCallback? onSendProgress,
  }) async {
    try {
      return await dio.post<T>(
        path,
        data: formData,
        onSendProgress: onSendProgress,
        options: Options(headers: headers),
      );
    } on DioException catch (e) {
      throw _handleDioError(e);
    } catch (e) {
      throw FailureHandler.handleError(e);
    }
  }

  Failure _handleDioError(DioException error) {
    switch (error.type) {
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.sendTimeout:
      case DioExceptionType.receiveTimeout:
        return const NetworkFailure(
          message: 'انتهت مهلة الاتصال',
          code: 'TIMEOUT',
        );

      case DioExceptionType.badResponse:
        return _handleHttpError(error);

      case DioExceptionType.cancel:
        return const NetworkFailure(
          message: 'تم إلغاء الطلب',
          code: 'CANCELLED',
        );

      case DioExceptionType.connectionError:
      case DioExceptionType.unknown:
        return const NetworkFailure(
          message: 'لا يمكن الاتصال بالإنترنت',
          code: 'CONNECTION_ERROR',
        );

      default:
        return GeneralFailure(
          message: 'حدث خطأ غير متوقع',
          code: 'UNKNOWN_ERROR',
          error: error,
        );
    }
  }

  Failure _handleHttpError(DioException error) {
    final statusCode = error.response?.statusCode;
    final responseData = error.response?.data;

    String message = 'حدث خطأ في الخادم';
    String? code;

    // Try to extract error message from response
    if (responseData != null) {
      if (responseData is Map<String, dynamic>) {
        message = responseData['message'] ??
                 responseData['error'] ??
                 responseData['detail'] ??
                 message;
        code = responseData['code']?.toString();
      }
    }

    switch (statusCode) {
      case 400:
        return ValidationFailure(
          message: message.isNotEmpty ? message : 'طلب غير صالح',
          code: code ?? 'BAD_REQUEST',
          fieldErrors: _extractFieldErrors(responseData),
        );

      case 401:
        return AuthFailure(
          message: message.isNotEmpty ? message : 'غير مصرح لك بالوصول',
          code: code ?? 'UNAUTHORIZED',
        );

      case 403:
        return AuthFailure(
          message: message.isNotEmpty ? message : 'ليس لديك صلاحية للقيام بهذا الإجراء',
          code: code ?? 'FORBIDDEN',
        );

      case 404:
        return NotFoundFailure(
          message: message.isNotEmpty ? message : 'العنصر المطلوب غير موجود',
          code: code ?? 'NOT_FOUND',
        );

      case 422:
        return ValidationFailure(
          message: message.isNotEmpty ? message : 'البيانات المدخلة غير صحيحة',
          code: code ?? 'VALIDATION_ERROR',
          fieldErrors: _extractFieldErrors(responseData),
        );

      case 429:
        return NetworkFailure(
          message: message.isNotEmpty ? message : 'تم تجاوز الحد المسموح من الطلبات',
          code: code ?? 'TOO_MANY_REQUESTS',
        );

      case 500:
      case 502:
      case 503:
      case 504:
        return ServerFailure(
          message: message.isNotEmpty ? message : 'خطأ في الخادم، يرجى المحاولة لاحقاً',
          code: code ?? 'SERVER_ERROR',
        );

      default:
        return ServerFailure(
          message: message,
          code: code ?? 'HTTP_ERROR_$statusCode',
          error: error,
        );
    }
  }

  Map<String, List<String>>? _extractFieldErrors(dynamic responseData) {
    if (responseData is Map<String, dynamic>) {
      final errors = responseData['errors'] ?? responseData['field_errors'];
      if (errors is Map<String, dynamic>) {
        final fieldErrors = <String, List<String>>{};
        errors.forEach((key, value) {
          if (value is List) {
            fieldErrors[key] = value.cast<String>();
          } else if (value is String) {
            fieldErrors[key] = [value];
          }
        });
        return fieldErrors;
      }
    }
    return null;
  }

  String _generateRequestId() {
    return '${DateTime.now().millisecondsSinceEpoch}-${DateTime.now().microsecond}';
  }
}