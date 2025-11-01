import 'dart:async';
import 'dart:io';
import 'package:flutter/foundation.dart';
import '../../domain/failures/failure.dart';

/// Centralized error handling for Supabase operations
class ErrorHandler {
  /// Handle Supabase PostgrestException
  static Failure handlePostgrestException(Exception e) {
    debugPrint('PostgrestException: ${e.toString()}');

    switch (e.toString()) {
      case 'PGRST116':
        return NotFoundFailure(
          message: 'Resource not found',
          details: e.toString(),
        );
      case '23505': // Unique constraint violation
        return ValidationFailure(
          message: 'Duplicate entry: ${e.toString()}',
          details: e.toString(),
        );
      case '23503': // Foreign key constraint violation
        return ValidationFailure(
          message: 'Invalid reference: ${e.toString()}',
          details: e.toString(),
        );
      case '23514': // Check constraint violation
        return ValidationFailure(
          message: 'Invalid data: ${e.toString()}',
          details: e.toString(),
        );
      case '42P01': // Undefined table
        return ServerFailure(
          message: 'Database table not found',
          details: e.toString(),
        );
      case '42P07': // Duplicate table
        return ServerFailure(
          message: 'Database table already exists',
          details: e.toString(),
        );
      default:
        return ServerFailure(
          message: 'Database error: ${e.toString()}',
          details: e.toString(),
          metadata: {'code': e.toString(), 'hint': e.toString()},
        );
    }
  }

  /// Handle Supabase AuthException
  static Failure handleAuthException(Exception e) {
    debugPrint('AuthException: ${e?.toString()}');

    switch (e.toString()) {
      case 'Invalid login credentials':
        return AuthenticationFailure(
          message: 'Invalid email or password',
          details: e.toString(),
        );
      case 'Email not confirmed':
        return AuthenticationFailure(
          message: 'Please confirm your email address',
          details: e.toString(),
        );
      case 'User already registered':
        return ValidationFailure(
          message: 'Email already registered',
          details: e.toString(),
        );
      case 'Password should be at least 6 characters':
        return ValidationFailure(
          message: 'Password must be at least 6 characters',
          details: e.toString(),
        );
      case 'Invalid email':
        return ValidationFailure(
          message: 'Invalid email format',
          details: e.toString(),
        );
      case 'Too many requests':
        return ServerFailure(
          message: 'Too many requests. Please try again later',
          details: e.toString(),
        );
      case 'Token has expired':
        return AuthenticationFailure(
          message: 'Session expired. Please sign in again',
          details: e.toString(),
        );
      default:
        return AuthenticationFailure(
          message: 'Authentication error: ${e.toString()}',
          details: e.toString(),
        );
    }
  }

  /// Handle general exceptions
  static Failure handleGeneralException(dynamic error) {
    debugPrint('General Exception: $error');

    if (error is SocketException ||
        error.toString().contains('SocketException')) {
      return NetworkFailure(
        message: 'Network connection failed',
        details: error.toString(),
      );
    } else if (error is TimeoutException ||
        error.toString().contains('TimeoutException')) {
      return NetworkFailure(
        message: 'Request timeout',
        details: error.toString(),
      );
    } else {
      return ServerFailure(
        message: 'Unexpected error occurred',
        details: error.toString(),
      );
    }
  }

  /// Handle specific error codes
  static Failure handleErrorCode(String code,
      {String? message, String? details}) {
    switch (code) {
      case 'user_not_found':
        return NotFoundFailure(
          message: message ?? 'User not found',
          details: details,
        );
      case 'attendance_not_found':
        return NotFoundFailure(
          message: message ?? 'Attendance record not found',
          details: details,
        );
      case 'subject_not_found':
        return NotFoundFailure(
          message: message ?? 'Subject not found',
          details: details,
        );
      case 'schedule_not_found':
        return NotFoundFailure(
          message: message ?? 'Schedule not found',
          details: details,
        );
      case 'class_not_found':
        return NotFoundFailure(
          message: message ?? 'Class not found',
          details: details,
        );
      case 'teacher_not_found':
        return NotFoundFailure(
          message: message ?? 'Teacher not found',
          details: details,
        );
      case 'student_not_found':
        return NotFoundFailure(
          message: message ?? 'Student not found',
          details: details,
        );
      case 'unauthorized':
        return AuthorizationFailure(
          message: message ?? 'Access denied',
          details: details,
        );
      case 'forbidden':
        return AuthorizationFailure(
          message: message ?? 'Operation not allowed',
          details: details,
        );
      case 'validation_error':
        return ValidationFailure(
          message: message ?? 'Validation failed',
          details: details,
        );
      case 'network_error':
        return NetworkFailure(
          message: message ?? 'Network error',
          details: details,
        );
      case 'server_error':
        return ServerFailure(
          message: message ?? 'Server error',
          details: details,
        );
      default:
        return ServerFailure(
          message: message ?? 'Unknown error',
          details: details,
        );
    }
  }
}
