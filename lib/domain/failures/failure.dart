class Failure {
  final String message;
  final String? code;
  final String? details;
  final Map<String, dynamic>? metadata;

  Failure({
    required this.message,
    required this.code,
    this.details,
    this.metadata,
  });

  @override
  String toString() {
    return 'Failure(message: $message, code: $code, details: $details)';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is Failure &&
        other.message == message &&
        other.code == code &&
        other.details == details;
  }

  @override
  int get hashCode {
    return message.hashCode ^ code.hashCode ^ details.hashCode;
  }
}

// Specific failure types for better error handling
class NetworkFailure extends Failure {
  NetworkFailure({String? message, String? details})
      : super(
          message: message ?? 'Network connection failed',
          code: 'network_error',
          details: details,
        );
}

class ServerFailure extends Failure {
  ServerFailure(
      {String? message, String? details, Map<String, dynamic>? metadata})
      : super(
          message: message ?? 'Server error occurred',
          code: 'server_error',
          details: details,
          metadata: metadata,
        );
}

class ValidationFailure extends Failure {
  ValidationFailure(
      {String? message, String? details, Map<String, dynamic>? metadata})
      : super(
          message: message ?? 'Validation failed',
          code: 'validation_error',
          details: details,
          metadata: metadata,
        );
}

class AuthenticationFailure extends Failure {
  AuthenticationFailure({String? message, String? details})
      : super(
          message: message ?? 'Authentication failed',
          code: 'authentication_error',
          details: details,
        );
}

class AuthorizationFailure extends Failure {
  AuthorizationFailure({String? message, String? details})
      : super(
          message: message ?? 'Access denied',
          code: 'authorization_error',
          details: details,
        );
}

class NotFoundFailure extends Failure {
  NotFoundFailure({String? message, String? details})
      : super(
          message: message ?? 'Resource not found',
          code: 'not_found',
          details: details,
        );
}

class DatabaseFailure extends Failure {
  DatabaseFailure({String? message, String? details})
      : super(
          message: message ?? 'Database error occurred',
          code: 'database_error',
          details: details,
        );
}

class AuthFailure extends Failure {
  AuthFailure({String? message, String? details})
      : super(
          message: message ?? 'Authentication error occurred',
          code: 'auth_error',
          details: details,
        );
}
