import 'package:equatable/equatable.dart';

/// Base class for all failures in the application
/// Provides a consistent way to handle errors across layers
abstract class Failure extends Equatable {

  const Failure({required this.message, this.code});
  final String message;
  final int? code;

  @override
  List<Object?> get props => [message, code];

  @override
  String toString() => 'Failure(message: $message, code: $code)';
}

/// Network-related failures (connectivity, timeouts, etc.)
class NetworkFailure extends Failure {
  const NetworkFailure({required super.message, super.code});
}

/// Server-related failures (4xx, 5xx errors)
class ServerFailure extends Failure {
  const ServerFailure({required super.message, super.code});
}

/// Authentication/Authorization failures
class UnauthorizedFailure extends Failure {
  const UnauthorizedFailure({
    super.message = 'Unauthorized access',
    super.code = 401,
  });
}

/// Validation failures (invalid input, business rule violations)
class ValidationFailure extends Failure {
  const ValidationFailure({required super.message, super.code});
}

/// Cache/Storage failures
class CacheFailure extends Failure {
  const CacheFailure({required super.message, super.code});
}

/// Unknown/Unexpected failures
class UnknownFailure extends Failure {
  const UnknownFailure({
    super.message = 'An unexpected error occurred',
    super.code,
  });
}
