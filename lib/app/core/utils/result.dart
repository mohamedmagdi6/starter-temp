import '../errors/failure.dart';

/// Result type for handling success and failure cases
/// Prevents throwing exceptions and makes error handling explicit
sealed class Result<T> {
  const Result();
}

/// Success result containing data
class Success<T> extends Result<T> {

  const Success(this.data);
  final T data;

  @override
  String toString() => 'Success(data: $data)';

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is Success<T> &&
          runtimeType == other.runtimeType &&
          data == other.data;

  @override
  int get hashCode => data.hashCode;
}

/// Failure result containing error information
class FailureResult<T> extends Result<T> {

  const FailureResult(this.failure);
  final Failure failure;

  @override
  String toString() => 'FailureResult(failure: $failure)';

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is FailureResult<T> &&
          runtimeType == other.runtimeType &&
          failure == other.failure;

  @override
  int get hashCode => failure.hashCode;
}
