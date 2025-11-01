import 'package:dartz/dartz.dart';
import '../../domain/failures/failure.dart';

/// Wrapper for API responses with success and error handling
class ResponseWrapper<T> {
  final bool isSuccess;
  final T? data;
  final Failure? failure;
  final String? message;
  final Map<String, dynamic>? metadata;

  const ResponseWrapper._({
    required this.isSuccess,
    this.data,
    this.failure,
    this.message,
    this.metadata,
  });

  factory ResponseWrapper.success({
    required T data,
    String? message,
    Map<String, dynamic>? metadata,
  }) {
    return ResponseWrapper._(
      isSuccess: true,
      data: data,
      message: message,
      metadata: metadata,
    );
  }

  factory ResponseWrapper.failure({
    required Failure failure,
    String? message,
    Map<String, dynamic>? metadata,
  }) {
    return ResponseWrapper._(
      isSuccess: false,
      failure: failure,
      message: message,
      metadata: metadata,
    );
  }

  /// Convert from Either<Failure, T> to ResponseWrapper<T>
  factory ResponseWrapper.fromEither(Either<Failure, T> either) {
    return either.fold(
      (failure) => ResponseWrapper.failure(failure: failure),
      (data) => ResponseWrapper.success(data: data),
    );
  }

  /// Convert to Either<Failure, T>
  Either<Failure, T> toEither() {
    if (isSuccess && data != null) {
      return right(data!);
    } else if (failure != null) {
      return left(failure!);
    } else {
      return left(ServerFailure(message: 'Unknown error occurred'));
    }
  }

  /// Check if response is successful
  bool get isError => !isSuccess;

  /// Get error message
  String get errorMessage => failure?.message ?? message ?? 'Unknown error';

  /// Get error code
  String? get errorCode => failure?.code;

  @override
  String toString() {
    if (isSuccess) {
      return 'ResponseWrapper.success(data: $data, message: $message)';
    } else {
      return 'ResponseWrapper.failure(failure: $failure, message: $message)';
    }
  }
}

/// Utility class for handling common response patterns
class ResponseHandler {
  /// Handle network errors
  static ResponseWrapper<T> handleNetworkError<T>(dynamic error) {
    return ResponseWrapper.failure(
      failure: NetworkFailure(
        message: 'Network connection failed',
        details: error.toString(),
      ),
    );
  }

  /// Handle server errors
  static ResponseWrapper<T> handleServerError<T>(dynamic error,
      {String? customMessage}) {
    return ResponseWrapper.failure(
      failure: ServerFailure(
        message: customMessage ?? 'Server error occurred',
        details: error.toString(),
      ),
    );
  }

  /// Handle validation errors
  static ResponseWrapper<T> handleValidationError<T>(String message,
      {Map<String, dynamic>? metadata}) {
    return ResponseWrapper.failure(
      failure: ValidationFailure(
        message: message,
        metadata: metadata,
      ),
    );
  }

  /// Handle authentication errors
  static ResponseWrapper<T> handleAuthError<T>(String message) {
    return ResponseWrapper.failure(
      failure: AuthenticationFailure(message: message),
    );
  }

  /// Handle authorization errors
  static ResponseWrapper<T> handleAuthorizationError<T>(String message) {
    return ResponseWrapper.failure(
      failure: AuthorizationFailure(message: message),
    );
  }

  /// Handle not found errors
  static ResponseWrapper<T> handleNotFoundError<T>(String resource) {
    return ResponseWrapper.failure(
      failure: NotFoundFailure(
        message: '$resource not found',
      ),
    );
  }

  /// Create success response
  static ResponseWrapper<T> success<T>(T data,
      {String? message, Map<String, dynamic>? metadata}) {
    return ResponseWrapper.success(
      data: data,
      message: message,
      metadata: metadata,
    );
  }
}
