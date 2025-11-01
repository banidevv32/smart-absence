import 'package:dartz/dartz.dart';
import '../../domain/failures/failure.dart';

/// Comprehensive response wrapper for schedule operations
class ScheduleResponseWrapper<T> {
  final bool isSuccess;
  final T? data;
  final Failure? failure;
  final String? message;
  final Map<String, dynamic>? metadata;
  final DateTime timestamp;

  ScheduleResponseWrapper._({
    required this.isSuccess,
    this.data,
    this.failure,
    this.message,
    this.metadata,
    required this.timestamp,
  });

  /// Create a success response
  factory ScheduleResponseWrapper.success({
    required T data,
    String? message,
    Map<String, dynamic>? metadata,
  }) {
    return ScheduleResponseWrapper._(
      isSuccess: true,
      data: data,
      message: message ?? 'Operation completed successfully',
      metadata: metadata,
      timestamp: DateTime.now(),
    );
  }

  /// Create a failure response
  factory ScheduleResponseWrapper.failure({
    required Failure failure,
    String? message,
    Map<String, dynamic>? metadata,
  }) {
    return ScheduleResponseWrapper._(
      isSuccess: false,
      failure: failure,
      message: message ?? failure.message,
      metadata: metadata,
      timestamp: DateTime.now(),
    );
  }

  /// Create from Either<Failure, T>
  factory ScheduleResponseWrapper.fromEither(Either<Failure, T> either) {
    return either.fold(
      (failure) => ScheduleResponseWrapper.failure(failure: failure),
      (data) => ScheduleResponseWrapper.success(data: data),
    );
  }

  /// Check if the response is successful
  bool get isFailure => !isSuccess;

  /// Get the error message if failed
  String get errorMessage => failure?.message ?? message ?? 'Unknown error';

  /// Get the success message if successful
  String get successMessage => message ?? 'Operation completed successfully';

  /// Convert to Either<Failure, T>
  Either<Failure, T> toEither() {
    if (isSuccess && data != null) {
      return right(data as T);
    } else if (failure != null) {
      return left(failure!);
    } else {
      return left(ServerFailure(
        message: 'Unknown error occurred',
        details: 'Response wrapper contains no data or failure information',
      ));
    }
  }

  /// Map the data if successful
  ScheduleResponseWrapper<R> map<R>(R Function(T) mapper) {
    if (isSuccess && data != null) {
      try {
        final mappedData = mapper(data as T);
        return ScheduleResponseWrapper.success(
          data: mappedData,
          message: message,
          metadata: metadata,
        );
      } catch (e) {
        return ScheduleResponseWrapper.failure(
          failure: ServerFailure(
            message: 'Error mapping data',
            details: e.toString(),
          ),
        );
      }
    } else {
      return ScheduleResponseWrapper.failure(
        failure: failure ??
            ServerFailure(
              message: 'Cannot map failed response',
              details: 'Response is not successful',
            ),
      );
    }
  }

  /// Chain another operation if successful
  Future<ScheduleResponseWrapper<R>> flatMap<R>(
    Future<ScheduleResponseWrapper<R>> Function(T) mapper,
  ) async {
    if (isSuccess && data != null) {
      return await mapper(data as T);
    } else {
      return ScheduleResponseWrapper.failure(
        failure: failure ??
            ServerFailure(
              message: 'Cannot chain failed response',
              details: 'Response is not successful',
            ),
      );
    }
  }

  /// Execute a function if successful
  ScheduleResponseWrapper<T> onSuccess(void Function(T) callback) {
    if (isSuccess && data != null) {
      callback(data as T);
    }
    return this;
  }

  /// Execute a function if failed
  ScheduleResponseWrapper<T> onFailure(void Function(Failure) callback) {
    if (isFailure && failure != null) {
      callback(failure!);
    }
    return this;
  }

  /// Get data or throw exception
  T getOrThrow() {
    if (isSuccess && data != null) {
      return data as T;
    } else {
      throw Exception(errorMessage);
    }
  }

  /// Get data or return default value
  T getOrElse(T defaultValue) {
    if (isSuccess && data != null) {
      return data as T;
    } else {
      return defaultValue;
    }
  }

  /// Get data or return null
  T? getOrNull() {
    if (isSuccess && data != null) {
      return data as T;
    } else {
      return null;
    }
  }

  @override
  String toString() {
    return 'ScheduleResponseWrapper{isSuccess: $isSuccess, data: $data, failure: $failure, message: $message, timestamp: $timestamp}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is ScheduleResponseWrapper<T> &&
        other.isSuccess == isSuccess &&
        other.data == data &&
        other.failure == failure &&
        other.message == message &&
        other.timestamp == timestamp;
  }

  @override
  int get hashCode {
    return Object.hash(
      isSuccess,
      data,
      failure,
      message,
      timestamp,
    );
  }
}

/// Extension methods for Either<Failure, T> to work with ScheduleResponseWrapper
extension EitherScheduleExtension<T> on Either<Failure, T> {
  /// Convert Either to ScheduleResponseWrapper
  ScheduleResponseWrapper<T> toScheduleResponse() {
    return ScheduleResponseWrapper.fromEither(this);
  }
}

/// Extension methods for Future<Either<Failure, T>> to work with ScheduleResponseWrapper
extension FutureEitherScheduleExtension<T> on Future<Either<Failure, T>> {
  /// Convert Future<Either<Failure, T>> to Future<ScheduleResponseWrapper<T>>
  Future<ScheduleResponseWrapper<T>> toScheduleResponse() async {
    final either = await this;
    return either.toScheduleResponse();
  }
}

/// Utility class for common schedule operations
class ScheduleResponseUtils {
  /// Create a success response with analytics data
  static ScheduleResponseWrapper<Map<String, dynamic>> analyticsSuccess({
    required Map<String, dynamic> data,
    String? message,
  }) {
    return ScheduleResponseWrapper.success(
      data: data,
      message: message ?? 'Analytics data retrieved successfully',
      metadata: {
        'type': 'analytics',
        'timestamp': DateTime.now().toIso8601String(),
      },
    );
  }

  /// Create a success response with report data
  static ScheduleResponseWrapper<Map<String, dynamic>> reportSuccess({
    required Map<String, dynamic> data,
    String? message,
  }) {
    return ScheduleResponseWrapper.success(
      data: data,
      message: message ?? 'Report generated successfully',
      metadata: {
        'type': 'report',
        'timestamp': DateTime.now().toIso8601String(),
      },
    );
  }

  /// Create a success response with utilization data
  static ScheduleResponseWrapper<Map<String, dynamic>> utilizationSuccess({
    required Map<String, dynamic> data,
    String? message,
  }) {
    return ScheduleResponseWrapper.success(
      data: data,
      message: message ?? 'Utilization data retrieved successfully',
      metadata: {
        'type': 'utilization',
        'timestamp': DateTime.now().toIso8601String(),
      },
    );
  }

  /// Create a validation error response
  static ScheduleResponseWrapper<T> validationError<T>({
    required String message,
    Map<String, dynamic>? details,
  }) {
    return ScheduleResponseWrapper.failure(
      failure: ValidationFailure(
        message: message,
        details: details?.toString(),
      ),
      message: message,
      metadata: {
        'type': 'validation_error',
        'timestamp': DateTime.now().toIso8601String(),
        'details': details,
      },
    );
  }

  /// Create a network error response
  static ScheduleResponseWrapper<T> networkError<T>({
    required String message,
    Map<String, dynamic>? details,
  }) {
    return ScheduleResponseWrapper.failure(
      failure: NetworkFailure(
        message: message,
        details: details?.toString(),
      ),
      message: message,
      metadata: {
        'type': 'network_error',
        'timestamp': DateTime.now().toIso8601String(),
        'details': details,
      },
    );
  }

  /// Create a server error response
  static ScheduleResponseWrapper<T> serverError<T>({
    required String message,
    Map<String, dynamic>? details,
  }) {
    return ScheduleResponseWrapper.failure(
      failure: ServerFailure(
        message: message,
        details: details?.toString(),
      ),
      message: message,
      metadata: {
        'type': 'server_error',
        'timestamp': DateTime.now().toIso8601String(),
        'details': details,
      },
    );
  }

  /// Create an authorization error response
  static ScheduleResponseWrapper<T> authorizationError<T>({
    required String message,
    Map<String, dynamic>? details,
  }) {
    return ScheduleResponseWrapper.failure(
      failure: AuthorizationFailure(
        message: message,
        details: details?.toString(),
      ),
      message: message,
      metadata: {
        'type': 'authorization_error',
        'timestamp': DateTime.now().toIso8601String(),
        'details': details,
      },
    );
  }

  /// Create a not found error response
  static ScheduleResponseWrapper<T> notFoundError<T>({
    required String message,
    Map<String, dynamic>? details,
  }) {
    return ScheduleResponseWrapper.failure(
      failure: NotFoundFailure(
        message: message,
        details: details?.toString(),
      ),
      message: message,
      metadata: {
        'type': 'not_found_error',
        'timestamp': DateTime.now().toIso8601String(),
        'details': details,
      },
    );
  }
}
