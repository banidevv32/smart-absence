import 'dart:io';
import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import '../../core/config/api_config.dart';
import '../../core/network/api_client.dart';
import '../../core/utils/logger.dart';
import '../../domain/entities/user_entity.dart';
import '../../domain/failures/failure.dart';
import '../../domain/repositories/auth_repository.dart';
import '../models/user_model.dart';
import '../../core/services/session_service.dart';

class AuthRepository implements IAuthRepository {
  final ApiClient _apiClient;

  AuthRepository(this._apiClient);

  @override
  Future<Either<Failure, UserEntity>> signInWithEmailAndPassword({
    required String email,
    required String password,
  }) async {
    try {
      Logger.info('Attempting sign in with email: $email');

      final response = await _apiClient.post(
        ApiConfig.authSignIn,
        data: {
          'email': email,
          'password': password,
        },
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
        final responseData = response.data;

        // Extract token if provided
        if (responseData['token'] != null) {
          await _apiClient.setToken(responseData['token'] as String);
        }

        // Extract user data
        final userData = responseData['user'] ?? responseData;
        final user = UserModel.fromJson(userData).toDomain();

        // Note: Session is saved by SessionController, not here
        Logger.info('User sign in successful: ${user.name}');
        return right(user);
      } else {
        final errorMessage = response.data['message'] ?? 'Sign in failed';
        final errorCode = response.data['code'] ?? 'sign_in_failed';
        Logger.warning('Sign in failed: $errorMessage');
        return left(Failure(message: errorMessage, code: errorCode));
      }
    } on DioException catch (e) {
      return _handleDioError(e);
    } catch (e) {
      Logger.error('Error in signInWithEmailAndPassword: $e', error: e);
      debugPrint('Error in signInWithEmailAndPassword: $e');
      return left(Failure(message: 'Server error', code: 'server_error'));
    }
  }

  @override
  Future<Either<Failure, UserEntity>> signInWithFaceRecognition({
    required String faceId,
  }) async {
    try {
      Logger.info('Attempting face recognition sign in with face ID: $faceId');

      final response = await _apiClient.post(
        ApiConfig.authFaceRecognition,
        data: {
          'face_id': faceId,
        },
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
        final responseData = response.data;

        // Extract token if provided
        if (responseData['token'] != null) {
          await _apiClient.setToken(responseData['token'] as String);
        }

        // Extract user data
        final userData = responseData['user'] ?? responseData;
        final user = UserModel.fromJson(userData).toDomain();

        // Note: Session is saved by SessionController, not here
        Logger.info('Face recognition sign in successful: ${user.name}');
        return right(user);
      } else {
        final errorMessage =
            response.data['message'] ?? 'Face recognition failed';
        final errorCode = response.data['code'] ?? 'face_recognition_failed';
        Logger.warning('Face recognition failed: $errorMessage');
        return left(Failure(message: errorMessage, code: errorCode));
      }
    } on DioException catch (e) {
      return _handleDioError(e);
    } catch (e) {
      Logger.error('Error in signInWithFaceRecognition: $e', error: e);
      debugPrint('Error in signInWithFaceRecognition: $e');
      return left(Failure(message: 'Server error', code: 'server_error'));
    }
  }

  @override
  Future<Either<Failure, Unit>> signOut() async {
    try {
      Logger.info('User signing out');

      try {
        // Try to call API sign out endpoint
        await _apiClient.post(ApiConfig.authSignOut);
      } catch (e) {
        // Continue even if API call fails
        Logger.warning(
            'API sign out failed, but continuing local sign out: $e');
      }

      // Clear token and session locally
      await _apiClient.clearToken();
      await SessionService.instance.clearSession();

      Logger.info('User sign out successful');
      return right(unit);
    } catch (e) {
      Logger.error('Error in signOut: $e', error: e);
      debugPrint('Error in signOut: $e');
      // Even if there's an error, clear local session
      await _apiClient.clearToken();
      await SessionService.instance.clearSession();
      return left(Failure(message: 'Sign out error', code: 'sign_out_error'));
    }
  }

  @override
  Future<Option<UserEntity>> getSignedInUser() async {
    try {
      Logger.debug('Getting signed in user');

      // First try to get from session
      final sessionUser = await SessionService.instance.getCurrentUser();
      if (sessionUser != null) {
        Logger.debug('User found in session: ${sessionUser.name}');
        return some(sessionUser);
      }

      // If not in session, try to get from API
      try {
        final response = await _apiClient.get(ApiConfig.authMe);

        if (response.statusCode == 200) {
          final userData = response.data['user'] ?? response.data;
          final user = UserModel.fromJson(userData).toDomain();

          // Note: Session is saved by SessionController if needed
          Logger.debug('User found via API: ${user.name}');
          return some(user);
        }
      } catch (e) {
        Logger.debug('Failed to get user from API: $e');
      }

      Logger.debug('No current user found');
      return none();
    } catch (e) {
      Logger.error('Error in getSignedInUser: $e', error: e);
      debugPrint('Error in getSignedInUser: $e');
      return none();
    }
  }

  @override
  Future<Either<Failure, UserEntity>> registerWithEmailAndPassword({
    required String email,
    required String password,
    required String name,
    required String phone,
    String? photoPath,
  }) async {
    try {
      Logger.info('Attempting user registration with email: $email');

      Response response;

      // If photo is provided, use multipart/form-data
      if (photoPath != null && photoPath.isNotEmpty) {
        final file = File(photoPath);
        if (await file.exists()) {
          Logger.info('Uploading registration with photo');

          final formData = FormData.fromMap({
            'email': email,
            'password': password,
            'name': name,
            'phone': phone,
            'photo': await MultipartFile.fromFile(
              photoPath,
              filename: 'profile_photo.jpg',
            ),
          });

          response = await _apiClient.post(
            ApiConfig.authRegister,
            data: formData,
            options: Options(
              contentType: 'multipart/form-data',
              headers: {
                'Content-Type': 'multipart/form-data',
              },
            ),
          );
        } else {
          Logger.warning('Photo file not found, registering without photo');
          // Fallback to JSON if file doesn't exist
          response = await _apiClient.post(
            ApiConfig.authRegister,
            data: {
              'email': email,
              'password': password,
              'name': name,
              'phone': phone,
            },
          );
        }
      } else {
        // No photo, use regular JSON
        response = await _apiClient.post(
          ApiConfig.authRegister,
          data: {
            'email': email,
            'password': password,
            'name': name,
            'phone': phone,
          },
        );
      }

      if (response.statusCode == 200 || response.statusCode == 201) {
        final responseData = response.data;

        // Extract token if provided
        if (responseData['token'] != null) {
          await _apiClient.setToken(responseData['token'] as String);
        }

        // Extract user data
        final userData = responseData['user'] ?? responseData;
        final user = UserModel.fromJson(userData).toDomain();

        // Save session
        await SessionService.instance.saveSession(user);

        Logger.info('User registration completed successfully: $name');
        return right(user);
      } else {
        final errorMessage = response.data['message'] ?? 'Registration failed';
        final errorCode = response.data['code'] ?? 'registration_failed';
        Logger.warning('Registration failed: $errorMessage');
        return left(Failure(message: errorMessage, code: errorCode));
      }
    } on DioException catch (e) {
      return _handleDioError(e);
    } catch (e) {
      Logger.error('Error in registerWithEmailAndPassword: $e', error: e);
      debugPrint('Error in registerWithEmailAndPassword: $e');
      return left(Failure(message: 'Server error', code: 'server_error'));
    }
  }

  @override
  Future<Either<Failure, UserEntity>> registerWithGoogle() async {
    try {
      Logger.info('Attempting Google OAuth registration');

      final response = await _apiClient.post(ApiConfig.authGoogle);

      if (response.statusCode == 200 || response.statusCode == 201) {
        final responseData = response.data;

        // Extract token if provided
        if (responseData['token'] != null) {
          await _apiClient.setToken(responseData['token'] as String);
        }

        // Extract user data
        final userData = responseData['user'] ?? responseData;
        final user = UserModel.fromJson(userData).toDomain();

        // Save session
        await SessionService.instance.saveSession(user);

        Logger.info('Google OAuth registration successful: ${user.name}');
        return right(user);
      } else {
        final errorMessage =
            response.data['message'] ?? 'Google sign in failed';
        final errorCode = response.data['code'] ?? 'google_signin_failed';
        Logger.warning('Google OAuth failed: $errorMessage');
        return left(Failure(message: errorMessage, code: errorCode));
      }
    } on DioException catch (e) {
      return _handleDioError(e);
    } catch (e) {
      Logger.error('Error in registerWithGoogle: $e', error: e);
      debugPrint('Error in registerWithGoogle: $e');
      return left(Failure(message: 'Server error', code: 'server_error'));
    }
  }

  /// Handle DioException and convert to Failure
  Either<Failure, UserEntity> _handleDioError(DioException error) {
    Logger.error('DioException: ${error.message}', error: error);

    if (error.response != null) {
      // Server responded with error status
      final statusCode = error.response!.statusCode;
      final responseData = error.response!.data;

      final errorMessage = responseData['message'] ??
          responseData['error'] ??
          _getDefaultErrorMessage(statusCode);
      final errorCode =
          responseData['code'] ?? _getDefaultErrorCode(statusCode);

      switch (statusCode) {
        case 400:
          return left(Failure(
            message: errorMessage,
            code: errorCode,
            details: responseData['details'],
          ));
        case 401:
          return left(Failure(
            message: errorMessage,
            code: 'unauthorized',
            details: 'Invalid credentials or token expired',
          ));
        case 403:
          return left(Failure(
            message: errorMessage,
            code: 'forbidden',
            details: 'Access denied',
          ));
        case 404:
          return left(Failure(
            message: errorMessage,
            code: 'not_found',
            details: 'Resource not found',
          ));
        case 409:
          return left(Failure(
            message: errorMessage,
            code: 'conflict',
            details: responseData['details'],
          ));
        case 422:
          return left(Failure(
            message: errorMessage,
            code: 'validation_error',
            details: responseData['details'],
            metadata: responseData['errors'],
          ));
        case 500:
        case 502:
        case 503:
          return left(Failure(
            message: errorMessage,
            code: 'server_error',
            details: 'Server error occurred',
          ));
        default:
          return left(Failure(
            message: errorMessage,
            code: errorCode,
            details: 'HTTP $statusCode',
          ));
      }
    } else if (error.type == DioExceptionType.connectionTimeout ||
        error.type == DioExceptionType.receiveTimeout ||
        error.type == DioExceptionType.sendTimeout) {
      return left(Failure(
        message: 'Connection timeout. Please check your internet connection.',
        code: 'timeout',
      ));
    } else if (error.type == DioExceptionType.connectionError) {
      return left(Failure(
        message: 'No internet connection. Please check your network.',
        code: 'network_error',
      ));
    } else {
      return left(Failure(
        message: error.message ?? 'An unexpected error occurred',
        code: 'unknown_error',
      ));
    }
  }

  String _getDefaultErrorMessage(int? statusCode) {
    switch (statusCode) {
      case 400:
        return 'Bad request';
      case 401:
        return 'Unauthorized';
      case 403:
        return 'Forbidden';
      case 404:
        return 'Not found';
      case 409:
        return 'Conflict';
      case 422:
        return 'Validation error';
      case 500:
        return 'Internal server error';
      case 502:
        return 'Bad gateway';
      case 503:
        return 'Service unavailable';
      default:
        return 'An error occurred';
    }
  }

  String _getDefaultErrorCode(int? statusCode) {
    switch (statusCode) {
      case 400:
        return 'bad_request';
      case 401:
        return 'unauthorized';
      case 403:
        return 'forbidden';
      case 404:
        return 'not_found';
      case 409:
        return 'conflict';
      case 422:
        return 'validation_error';
      case 500:
      case 502:
      case 503:
        return 'server_error';
      default:
        return 'unknown_error';
    }
  }
}
