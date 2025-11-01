import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import '../../core/config/api_config.dart';
import '../../core/network/api_client.dart';
import '../../core/utils/logger.dart';
import '../../domain/entities/class_entity.dart';
import '../../domain/failures/failure.dart';
import '../../domain/repositories/class_repository.dart';
import '../models/class_model.dart';

class ClassRepository implements IClassRepository {
  final ApiClient _apiClient;

  ClassRepository(this._apiClient);

  @override
  Future<Either<Failure, List<ClassEntity>>> getAllClasses() async {
    try {
      Logger.info('Fetching all active classes');
      final response = await _apiClient.get(
        ApiConfig.classes,
      );

      if (response.statusCode == 200) {
        final responseData = response.data;
        final classesData =
            responseData['classes'] ?? responseData['data'] ?? [];

        final classes = (classesData as List)
            .map((json) => ClassModel.fromJson(json).toDomain())
            .toList();

        Logger.info('Successfully fetched ${classes.length} classes');
        return right(classes);
      } else {
        final errorMessage =
            response.data['message'] ?? 'Failed to fetch classes';
        final errorCode = response.data['code'] ?? 'fetch_classes_failed';
        Logger.warning('Failed to fetch classes: $errorMessage');
        return left(Failure(message: errorMessage, code: errorCode));
      }
    } on DioException catch (e) {
      return _handleDioError(e);
    } catch (e) {
      Logger.error('Error in getAllClasses: $e', error: e);
      debugPrint('Error in getAllClasses: $e');
      return left(Failure(message: 'Server error', code: 'server_error'));
    }
  }

  @override
  Future<Either<Failure, List<ClassEntity>>> getClassesByAcademicYear(
      String academicYear) async {
    try {
      Logger.info('Fetching classes for academic year: $academicYear');
      final response = await _apiClient.get(
        ApiConfig.classesByAcademicYear,
        queryParameters: {'academic_year': academicYear},
      );

      if (response.statusCode == 200) {
        final responseData = response.data;
        final classesData =
            responseData['classes'] ?? responseData['data'] ?? [];

        final classes = (classesData as List)
            .map((json) => ClassModel.fromJson(json).toDomain())
            .toList();

        Logger.info(
            'Successfully fetched ${classes.length} classes for academic year: $academicYear');
        return right(classes);
      } else {
        final errorMessage = response.data['message'] ??
            'Failed to fetch classes by academic year';
        final errorCode =
            response.data['code'] ?? 'fetch_classes_by_year_failed';
        Logger.warning(
            'Failed to fetch classes by academic year: $errorMessage');
        return left(Failure(message: errorMessage, code: errorCode));
      }
    } on DioException catch (e) {
      return _handleDioError(e);
    } catch (e) {
      Logger.error('Error in getClassesByAcademicYear: $e', error: e);
      debugPrint('Error in getClassesByAcademicYear: $e');
      return left(Failure(message: 'Server error', code: 'server_error'));
    }
  }

  @override
  Future<Either<Failure, List<ClassEntity>>> getClassesBySemester(
      String semester) async {
    try {
      Logger.info('Fetching classes for semester: $semester');
      final response = await _apiClient.get(
        ApiConfig.classesBySemester,
        queryParameters: {'semester': semester},
      );

      if (response.statusCode == 200) {
        final responseData = response.data;
        final classesData =
            responseData['classes'] ?? responseData['data'] ?? [];

        final classes = (classesData as List)
            .map((json) => ClassModel.fromJson(json).toDomain())
            .toList();

        Logger.info(
            'Successfully fetched ${classes.length} classes for semester: $semester');
        return right(classes);
      } else {
        final errorMessage =
            response.data['message'] ?? 'Failed to fetch classes by semester';
        final errorCode =
            response.data['code'] ?? 'fetch_classes_by_semester_failed';
        Logger.warning('Failed to fetch classes by semester: $errorMessage');
        return left(Failure(message: errorMessage, code: errorCode));
      }
    } on DioException catch (e) {
      return _handleDioError(e);
    } catch (e) {
      Logger.error('Error in getClassesBySemester: $e', error: e);
      debugPrint('Error in getClassesBySemester: $e');
      return left(Failure(message: 'Server error', code: 'server_error'));
    }
  }

  @override
  Future<Either<Failure, ClassEntity>> getClassById(String classId) async {
    try {
      Logger.info('Fetching class by ID: $classId');
      final response = await _apiClient.get(
        ApiConfig.classById(classId),
      );

      if (response.statusCode == 200) {
        final responseData = response.data;
        final classData =
            responseData['class'] ?? responseData['data'] ?? responseData;

        final classEntity = ClassModel.fromJson(classData).toDomain();
        Logger.info('Successfully fetched class: ${classEntity.name}');
        return right(classEntity);
      } else {
        final errorMessage = response.data['message'] ?? 'Class not found';
        final errorCode = response.data['code'] ?? 'class_not_found';
        Logger.warning('Class not found: $classId');
        return left(Failure(message: errorMessage, code: errorCode));
      }
    } on DioException catch (e) {
      return _handleDioError(e);
    } catch (e) {
      Logger.error('Error in getClassById: $e', error: e);
      debugPrint('Error in getClassById: $e');
      return left(Failure(message: 'Server error', code: 'server_error'));
    }
  }

  @override
  Future<Either<Failure, ClassEntity>> createClass({
    required String name,
    required String code,
    required String description,
    required String academicYear,
    required String semester,
    required int maxStudents,
  }) async {
    try {
      Logger.info('Creating new class: $name');
      final requestData = {
        'name': name,
        'code': code,
        'description': description,
        'academic_year': academicYear,
        'semester': semester,
        'max_students': maxStudents,
      };

      final response = await _apiClient.post(
        ApiConfig.classes,
        data: requestData,
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
        final responseData = response.data;
        final createdClassData =
            responseData['class'] ?? responseData['data'] ?? responseData;

        final classEntity = ClassModel.fromJson(createdClassData).toDomain();
        Logger.info('Successfully created class: $name');
        return right(classEntity);
      } else {
        final errorMessage =
            response.data['message'] ?? 'Failed to create class';
        final errorCode = response.data['code'] ?? 'create_class_failed';
        Logger.warning('Failed to create class: $errorMessage');
        return left(Failure(message: errorMessage, code: errorCode));
      }
    } on DioException catch (e) {
      return _handleDioError(e);
    } catch (e) {
      Logger.error('Error in createClass: $e', error: e);
      debugPrint('Error in createClass: $e');
      return left(Failure(message: 'Server error', code: 'server_error'));
    }
  }

  @override
  Future<Either<Failure, ClassEntity>> updateClass({
    required String classId,
    String? name,
    String? code,
    String? description,
    String? academicYear,
    String? semester,
    int? maxStudents,
    bool? isActive,
  }) async {
    try {
      Logger.info('Updating class: $classId');
      final updateData = <String, dynamic>{};

      if (name != null) updateData['name'] = name;
      if (code != null) updateData['code'] = code;
      if (description != null) updateData['description'] = description;
      if (academicYear != null) updateData['academic_year'] = academicYear;
      if (semester != null) updateData['semester'] = semester;
      if (maxStudents != null) updateData['max_students'] = maxStudents;
      if (isActive != null) updateData['is_active'] = isActive;

      final response = await _apiClient.put(
        ApiConfig.classById(classId),
        data: updateData,
      );

      if (response.statusCode == 200) {
        final responseData = response.data;
        final updatedClassData =
            responseData['class'] ?? responseData['data'] ?? responseData;

        final classEntity = ClassModel.fromJson(updatedClassData).toDomain();
        Logger.info('Successfully updated class: ${classEntity.name}');
        return right(classEntity);
      } else {
        final errorMessage =
            response.data['message'] ?? 'Failed to update class';
        final errorCode = response.data['code'] ?? 'update_class_failed';
        Logger.warning('Failed to update class: $errorMessage');
        return left(Failure(message: errorMessage, code: errorCode));
      }
    } on DioException catch (e) {
      return _handleDioError(e);
    } catch (e) {
      Logger.error('Error in updateClass: $e', error: e);
      debugPrint('Error in updateClass: $e');
      return left(Failure(message: 'Server error', code: 'server_error'));
    }
  }

  @override
  Future<Either<Failure, Unit>> deleteClass(String classId) async {
    try {
      Logger.info('Deleting class: $classId');
      final response = await _apiClient.delete(
        ApiConfig.classById(classId),
      );

      if (response.statusCode == 200 || response.statusCode == 204) {
        Logger.info('Successfully deleted class: $classId');
        return right(unit);
      } else {
        final errorMessage =
            response.data['message'] ?? 'Failed to delete class';
        final errorCode = response.data['code'] ?? 'delete_class_failed';
        Logger.warning('Failed to delete class: $errorMessage');
        return left(Failure(message: errorMessage, code: errorCode));
      }
    } on DioException catch (e) {
      return _handleDioError(e);
    } catch (e) {
      Logger.error('Error in deleteClass: $e', error: e);
      debugPrint('Error in deleteClass: $e');
      return left(Failure(message: 'Server error', code: 'server_error'));
    }
  }

  /// Handle DioException and convert to Failure
  Either<Failure, T> _handleDioError<T>(DioException error) {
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
            code: 'class_not_found',
            details: 'Class not found',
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
            details: 'Unexpected error',
          ));
      }
    } else {
      // Network error or no response
      if (error.type == DioExceptionType.connectionTimeout ||
          error.type == DioExceptionType.receiveTimeout ||
          error.type == DioExceptionType.sendTimeout) {
        return left(Failure(
          message: 'Connection timeout. Please check your internet connection.',
          code: 'timeout',
          details: error.message,
        ));
      } else if (error.type == DioExceptionType.connectionError) {
        return left(Failure(
          message: 'No internet connection. Please check your network.',
          code: 'network_error',
          details: error.message,
        ));
      } else {
        return left(Failure(
          message: 'Network error occurred',
          code: 'network_error',
          details: error.message ?? 'Unknown network error',
        ));
      }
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
        return 'Class not found';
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
        return 'class_not_found';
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
