import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import '../../core/config/api_config.dart';
import '../../core/network/api_client.dart';
import '../../core/utils/logger.dart';
import '../../domain/entities/subject_entity.dart';
import '../../domain/failures/failure.dart';
import '../../domain/repositories/subject_repository.dart';
import '../models/subject_model.dart';

class SubjectRepository implements ISubjectRepository {
  final ApiClient _apiClient;

  SubjectRepository(this._apiClient);

  @override
  Future<Either<Failure, List<SubjectEntity>>> getAllSubjects() async {
    try {
      Logger.info('Fetching all active subjects');
      final response = await _apiClient.get(
        ApiConfig.subjects,
      );

      if (response.statusCode == 200) {
        final responseData = response.data;
        final subjectsData =
            responseData['subjects'] ?? responseData['data'] ?? [];

        final subjects = (subjectsData as List)
            .map((json) => SubjectModel.fromJson(json).toDomain())
            .toList();

        // Sort by name in ascending order
        subjects.sort((a, b) => a.name.compareTo(b.name));

        Logger.info('Successfully fetched ${subjects.length} subjects');
        return right(subjects);
      } else {
        final errorMessage =
            response.data['message'] ?? 'Failed to fetch subjects';
        final errorCode = response.data['code'] ?? 'fetch_subjects_failed';
        Logger.warning('Failed to fetch subjects: $errorMessage');
        return left(Failure(message: errorMessage, code: errorCode));
      }
    } on DioException catch (e) {
      return _handleDioError(e);
    } catch (e) {
      Logger.error('Error in getAllSubjects: $e', error: e);
      debugPrint('Error in getAllSubjects: $e');
      return left(Failure(message: 'Server error', code: 'server_error'));
    }
  }

  @override
  Future<Either<Failure, List<SubjectEntity>>> getSubjectsByTeacher(
      String teacherId) async {
    try {
      Logger.info('Fetching subjects for teacher: $teacherId');
      final response = await _apiClient.get(
        ApiConfig.subjectsByTeacher,
        queryParameters: {'teacher_id': teacherId},
      );

      if (response.statusCode == 200) {
        final responseData = response.data;
        final subjectsData =
            responseData['subjects'] ?? responseData['data'] ?? [];

        final subjects = (subjectsData as List)
            .map((json) => SubjectModel.fromJson(json).toDomain())
            .toList();

        // Sort by name in ascending order
        subjects.sort((a, b) => a.name.compareTo(b.name));

        Logger.info('Successfully fetched ${subjects.length} subjects');
        return right(subjects);
      } else {
        final errorMessage =
            response.data['message'] ?? 'Failed to fetch subjects';
        final errorCode = response.data['code'] ?? 'fetch_subjects_failed';
        Logger.warning('Failed to fetch subjects: $errorMessage');
        return left(Failure(message: errorMessage, code: errorCode));
      }
    } on DioException catch (e) {
      return _handleDioError(e);
    } catch (e) {
      Logger.error('Error in getSubjectsByTeacher: $e', error: e);
      debugPrint('Error in getSubjectsByTeacher: $e');
      return left(Failure(message: 'Server error', code: 'server_error'));
    }
  }

  @override
  Future<Either<Failure, List<SubjectEntity>>> getSubjectsByClass(
      String classId) async {
    try {
      Logger.info('Fetching subjects for class: $classId');
      final response = await _apiClient.get(
        ApiConfig.subjectsByClass,
        queryParameters: {'class_id': classId},
      );

      if (response.statusCode == 200) {
        final responseData = response.data;
        final subjectsData =
            responseData['subjects'] ?? responseData['data'] ?? [];

        final subjects = (subjectsData as List)
            .map((json) => SubjectModel.fromJson(json).toDomain())
            .toList();

        // Sort by name in ascending order
        subjects.sort((a, b) => a.name.compareTo(b.name));

        Logger.info('Successfully fetched ${subjects.length} subjects');
        return right(subjects);
      } else {
        final errorMessage =
            response.data['message'] ?? 'Failed to fetch subjects';
        final errorCode = response.data['code'] ?? 'fetch_subjects_failed';
        Logger.warning('Failed to fetch subjects: $errorMessage');
        return left(Failure(message: errorMessage, code: errorCode));
      }
    } on DioException catch (e) {
      return _handleDioError(e);
    } catch (e) {
      Logger.error('Error in getSubjectsByClass: $e', error: e);
      debugPrint('Error in getSubjectsByClass: $e');
      return left(Failure(message: 'Server error', code: 'server_error'));
    }
  }

  @override
  Future<Either<Failure, SubjectEntity>> getSubjectById(
      String subjectId) async {
    try {
      Logger.info('Fetching subject by ID: $subjectId');
      final response = await _apiClient.get(
        ApiConfig.subjectById(subjectId),
      );

      if (response.statusCode == 200) {
        final responseData = response.data;
        final subjectData =
            responseData['subject'] ?? responseData['data'] ?? responseData;

        final subject = SubjectModel.fromJson(subjectData).toDomain();
        Logger.info('Successfully fetched subject: ${subject.name}');
        return right(subject);
      } else {
        final errorMessage =
            response.data['message'] ?? 'Failed to fetch subject';
        final errorCode = response.data['code'] ?? 'fetch_subject_failed';
        Logger.warning('Failed to fetch subject: $errorMessage');
        return left(Failure(message: errorMessage, code: errorCode));
      }
    } on DioException catch (e) {
      return _handleDioError(e);
    } catch (e) {
      Logger.error('Error in getSubjectById: $e', error: e);
      debugPrint('Error in getSubjectById: $e');
      return left(Failure(message: 'Server error', code: 'server_error'));
    }
  }

  @override
  Future<Either<Failure, SubjectEntity>> createSubject({
    required String name,
    required String code,
    required String description,
    required String teacherId,
    required String classId,
    required int credits,
    required String semester,
    required String academicYear,
  }) async {
    try {
      Logger.info('Creating new subject: $name');
      final response = await _apiClient.post(
        ApiConfig.subjects,
        data: {
          'name': name,
          'code': code,
          'description': description,
          'teacher_id': teacherId,
          'class_id': classId,
          'credits': credits,
          'semester': semester,
          'academic_year': academicYear,
        },
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
        final responseData = response.data;
        final subjectData =
            responseData['subject'] ?? responseData['data'] ?? responseData;

        final subject = SubjectModel.fromJson(subjectData).toDomain();
        Logger.info('Successfully created subject: $name');
        return right(subject);
      } else {
        final errorMessage =
            response.data['message'] ?? 'Failed to create subject';
        final errorCode = response.data['code'] ?? 'create_subject_failed';
        Logger.warning('Failed to create subject: $errorMessage');
        return left(Failure(message: errorMessage, code: errorCode));
      }
    } on DioException catch (e) {
      return _handleDioError(e);
    } catch (e) {
      Logger.error('Error in createSubject: $e', error: e);
      debugPrint('Error in createSubject: $e');
      return left(Failure(message: 'Server error', code: 'server_error'));
    }
  }

  @override
  Future<Either<Failure, SubjectEntity>> updateSubject({
    required String subjectId,
    String? name,
    String? code,
    String? description,
    String? teacherId,
    String? classId,
    int? credits,
    String? semester,
    String? academicYear,
    bool? isActive,
  }) async {
    try {
      Logger.info('Updating subject: $subjectId');
      final updateData = <String, dynamic>{};

      if (name != null) updateData['name'] = name;
      if (code != null) updateData['code'] = code;
      if (description != null) updateData['description'] = description;
      if (teacherId != null) updateData['teacher_id'] = teacherId;
      if (classId != null) updateData['class_id'] = classId;
      if (credits != null) updateData['credits'] = credits;
      if (semester != null) updateData['semester'] = semester;
      if (academicYear != null) updateData['academic_year'] = academicYear;
      if (isActive != null) updateData['is_active'] = isActive;

      final response = await _apiClient.put(
        ApiConfig.subjectById(subjectId),
        data: updateData,
      );

      if (response.statusCode == 200) {
        final responseData = response.data;
        final subjectData =
            responseData['subject'] ?? responseData['data'] ?? responseData;

        final subject = SubjectModel.fromJson(subjectData).toDomain();
        Logger.info('Successfully updated subject: ${subject.name}');
        return right(subject);
      } else {
        final errorMessage =
            response.data['message'] ?? 'Failed to update subject';
        final errorCode = response.data['code'] ?? 'update_subject_failed';
        Logger.warning('Failed to update subject: $errorMessage');
        return left(Failure(message: errorMessage, code: errorCode));
      }
    } on DioException catch (e) {
      return _handleDioError(e);
    } catch (e) {
      Logger.error('Error in updateSubject: $e', error: e);
      debugPrint('Error in updateSubject: $e');
      return left(Failure(message: 'Server error', code: 'server_error'));
    }
  }

  @override
  Future<Either<Failure, Unit>> deleteSubject(String subjectId) async {
    try {
      Logger.info('Deleting subject: $subjectId');
      final response = await _apiClient.delete(
        ApiConfig.subjectById(subjectId),
      );

      if (response.statusCode == 200 || response.statusCode == 204) {
        Logger.info('Successfully deleted subject: $subjectId');
        return right(unit);
      } else {
        final errorMessage =
            response.data['message'] ?? 'Failed to delete subject';
        final errorCode = response.data['code'] ?? 'delete_subject_failed';
        Logger.warning('Failed to delete subject: $errorMessage');
        return left(Failure(message: errorMessage, code: errorCode));
      }
    } on DioException catch (e) {
      return _handleDioError(e);
    } catch (e) {
      Logger.error('Error in deleteSubject: $e', error: e);
      debugPrint('Error in deleteSubject: $e');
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
            code: errorCode,
            details: 'Subject not found',
          ));
        case 409:
          return left(Failure(
            message: errorMessage,
            code: errorCode,
            details: responseData['details'],
          ));
        case 422:
          return left(Failure(
            message: errorMessage,
            code: 'validation_error',
            details: responseData['errors'] ?? responseData['details'],
          ));
        case 500:
        case 502:
        case 503:
          return left(Failure(
            message: errorMessage,
            code: 'server_error',
            details: 'Internal server error',
          ));
        default:
          return left(Failure(
            message: errorMessage,
            code: errorCode,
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
        return 'server_error';
      case 502:
        return 'bad_gateway';
      case 503:
        return 'service_unavailable';
      default:
        return 'unknown_error';
    }
  }
}
