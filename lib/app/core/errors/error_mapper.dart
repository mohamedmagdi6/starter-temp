import 'dart:io';
import 'package:dio/dio.dart';
import 'app_exception.dart';
import 'failure.dart';

/// Maps exceptions to Failures
/// Centralizes error handling logic
class ErrorMapper {

  ErrorMapper._();
  /// Convert any error/exception to a Failure
  static Failure toFailure(dynamic error) {
    if (error is AppException) {
      return _mapAppException(error);
    }

    if (error is DioException) {
      return _mapDioException(error);
    }

    if (error is SocketException) {
      return NetworkFailure(
        message: 'No internet connection',
        code: error.osError?.errorCode,
      );
    }

    if (error is FormatException) {
      return const ValidationFailure(message: 'Invalid data format');
    }

    // Unknown error
    return UnknownFailure(
      message: error?.toString() ?? 'An unexpected error occurred',
    );
  }

  static Failure _mapAppException(AppException exception) {
    if (exception is NetworkException) {
      return NetworkFailure(message: exception.message, code: exception.code);
    }

    if (exception is ServerException) {
      return ServerFailure(message: exception.message, code: exception.code);
    }

    if (exception is UnauthorizedException) {
      return UnauthorizedFailure(
        message: exception.message,
        code: exception.code,
      );
    }

    if (exception is ValidationException) {
      return ValidationFailure(
        message: exception.message,
        code: exception.code,
      );
    }

    if (exception is CacheException) {
      return CacheFailure(message: exception.message, code: exception.code);
    }

    return UnknownFailure(message: exception.message);
  }

  static Failure _mapDioException(DioException exception) {
    switch (exception.type) {
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.sendTimeout:
      case DioExceptionType.receiveTimeout:
        return const NetworkFailure(
          message: 'Connection timeout. Please try again.',
        );

      case DioExceptionType.connectionError:
        return const NetworkFailure(message: 'No internet connection');

      case DioExceptionType.badResponse:
        final statusCode = exception.response?.statusCode;
        final message = _extractErrorMessage(exception.response?.data);

        if (statusCode == 401 || statusCode == 403) {
          return UnauthorizedFailure(
            message: message ?? 'Unauthorized access',
            code: statusCode,
          );
        }

        if (statusCode != null && statusCode >= 400 && statusCode < 500) {
          return ServerFailure(
            message: message ?? 'Client error occurred',
            code: statusCode,
          );
        }

        if (statusCode != null && statusCode >= 500) {
          return ServerFailure(
            message: message ?? 'Server error occurred',
            code: statusCode,
          );
        }

        return ServerFailure(
          message: message ?? 'Request failed',
          code: statusCode,
        );

      case DioExceptionType.cancel:
        return const NetworkFailure(message: 'Request was cancelled');

      case DioExceptionType.badCertificate:
        return const NetworkFailure(message: 'Certificate verification failed');

      case DioExceptionType.unknown:
        return NetworkFailure(
          message: exception.message ?? 'An unexpected error occurred',
        );
    }
  }

  static String? _extractErrorMessage(dynamic data) {
    if (data == null) return null;

    if (data is Map) {
      // Try common error message keys
      final message = data['message'] ?? data['error'] ?? data['msg'];
      return message?.toString();
    }

    if (data is String) {
      return data;
    }

    return null;
  }
}
