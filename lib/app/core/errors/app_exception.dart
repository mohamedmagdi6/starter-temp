/// Base exception class for application-specific exceptions
abstract class AppException implements Exception {

  const AppException({required this.message, this.code});
  final String message;
  final int? code;

  @override
  String toString() => 'AppException(message: $message, code: $code)';
}

/// Network-related exceptions
class NetworkException extends AppException {
  const NetworkException({required super.message, super.code});
}

/// Server error exceptions (4xx, 5xx)
class ServerException extends AppException {
  const ServerException({required super.message, super.code});
}

/// Authentication/Authorization exceptions
class UnauthorizedException extends AppException {
  const UnauthorizedException({
    super.message = 'Unauthorized',
    super.code = 401,
  });
}

/// Validation exceptions
class ValidationException extends AppException {
  const ValidationException({required super.message, super.code});
}

/// Cache/Storage exceptions
class CacheException extends AppException {
  const CacheException({required super.message, super.code});
}
