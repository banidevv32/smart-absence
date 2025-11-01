import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import '../../core/config/api_config.dart';
import '../../core/network/api_client.dart';
import '../../core/utils/logger.dart';
import '../../domain/entities/schedule_entity.dart';
import '../../domain/entities/current_active_schedule_entity.dart';
import '../../domain/failures/failure.dart';
import '../../domain/repositories/schedule_repository.dart';
import '../models/schedule_model.dart';

class ScheduleRepository implements IScheduleRepository {
  final ApiClient _apiClient;

  ScheduleRepository(this._apiClient);

  @override
  Future<Either<Failure, List<ScheduleEntity>>> getAllSchedules() async {
    try {
      Logger.info('Fetching all active schedules');
      final response = await _apiClient.get(
        ApiConfig.schedules,
      );

      if (response.statusCode == 200) {
        final responseData = response.data;
        final schedulesData =
            responseData['schedules'] ?? responseData['data'] ?? [];

        final schedules = (schedulesData as List)
            .map((json) => ScheduleModel.fromJson(json).toDomain())
            .toList();

        Logger.info('Successfully fetched ${schedules.length} schedules');
        return right(schedules);
      } else {
        final errorMessage =
            response.data['message'] ?? 'Failed to fetch schedules';
        final errorCode = response.data['code'] ?? 'fetch_schedules_failed';
        Logger.warning('Failed to fetch schedules: $errorMessage');
        return left(Failure(message: errorMessage, code: errorCode));
      }
    } on DioException catch (e) {
      return _handleDioError(e);
    } catch (e) {
      Logger.error('Error in getAllSchedules: $e', error: e);
      debugPrint('Error in getAllSchedules: $e');
      return left(Failure(message: 'Server error', code: 'server_error'));
    }
  }

  @override
  Future<Either<Failure, List<ScheduleEntity>>> getSchedulesBySubject(
      String subjectId) async {
    try {
      Logger.info('Fetching schedules for subject: $subjectId');
      final response = await _apiClient.get(
        ApiConfig.schedulesBySubject,
        queryParameters: {'subject_id': subjectId},
      );

      if (response.statusCode == 200) {
        final responseData = response.data;
        final schedulesData =
            responseData['schedules'] ?? responseData['data'] ?? [];

        final schedules = (schedulesData as List)
            .map((json) => ScheduleModel.fromJson(json).toDomain())
            .toList();

        Logger.info('Successfully fetched ${schedules.length} schedules');
        return right(schedules);
      } else {
        final errorMessage =
            response.data['message'] ?? 'Failed to fetch schedules';
        final errorCode = response.data['code'] ?? 'fetch_schedules_failed';
        Logger.warning('Failed to fetch schedules: $errorMessage');
        return left(Failure(message: errorMessage, code: errorCode));
      }
    } on DioException catch (e) {
      return _handleDioError(e);
    } catch (e) {
      Logger.error('Error in getSchedulesBySubject: $e', error: e);
      debugPrint('Error in getSchedulesBySubject: $e');
      return left(Failure(message: 'Server error', code: 'server_error'));
    }
  }

  @override
  Future<Either<Failure, List<ScheduleEntity>>> getSchedulesByTeacher(
      String teacherId) async {
    try {
      Logger.info('Fetching schedules for teacher: $teacherId');
      final response = await _apiClient.get(
        ApiConfig.schedulesByTeacher,
        queryParameters: {'teacher_id': teacherId},
      );

      if (response.statusCode == 200) {
        final responseData = response.data;
        final schedulesData =
            responseData['schedules'] ?? responseData['data'] ?? [];

        final schedules = (schedulesData as List)
            .map((json) => ScheduleModel.fromJson(json).toDomain())
            .toList();

        Logger.info('Successfully fetched ${schedules.length} schedules');
        return right(schedules);
      } else {
        final errorMessage =
            response.data['message'] ?? 'Failed to fetch schedules';
        final errorCode = response.data['code'] ?? 'fetch_schedules_failed';
        Logger.warning('Failed to fetch schedules: $errorMessage');
        return left(Failure(message: errorMessage, code: errorCode));
      }
    } on DioException catch (e) {
      return _handleDioError(e);
    } catch (e) {
      Logger.error('Error in getSchedulesByTeacher: $e', error: e);
      debugPrint('Error in getSchedulesByTeacher: $e');
      return left(Failure(message: 'Server error', code: 'server_error'));
    }
  }

  @override
  Future<Either<Failure, List<ScheduleEntity>>> getSchedulesByClass(
      String classId) async {
    try {
      Logger.info('Fetching schedules for class: $classId');
      final response = await _apiClient.get(
        ApiConfig.schedulesByClass,
        queryParameters: {'class_id': classId},
      );

      if (response.statusCode == 200) {
        final responseData = response.data;
        final schedulesData =
            responseData['schedules'] ?? responseData['data'] ?? [];

        final schedules = (schedulesData as List)
            .map((json) => ScheduleModel.fromJson(json).toDomain())
            .toList();

        Logger.info('Successfully fetched ${schedules.length} schedules');
        return right(schedules);
      } else {
        final errorMessage =
            response.data['message'] ?? 'Failed to fetch schedules';
        final errorCode = response.data['code'] ?? 'fetch_schedules_failed';
        Logger.warning('Failed to fetch schedules: $errorMessage');
        return left(Failure(message: errorMessage, code: errorCode));
      }
    } on DioException catch (e) {
      return _handleDioError(e);
    } catch (e) {
      Logger.error('Error in getSchedulesByClass: $e', error: e);
      debugPrint('Error in getSchedulesByClass: $e');
      return left(Failure(message: 'Server error', code: 'server_error'));
    }
  }

  @override
  Future<Either<Failure, List<ScheduleEntity>>> getTodaySchedules() async {
    try {
      Logger.info('Fetching today schedules');
      final response = await _apiClient.get(
        ApiConfig.schedulesToday,
      );

      if (response.statusCode == 200) {
        final responseData = response.data;
        final schedulesData =
            responseData['schedules'] ?? responseData['data'] ?? [];

        final schedules = (schedulesData as List)
            .map((json) => ScheduleModel.fromJson(json).toDomain())
            .toList();

        Logger.info('Successfully fetched ${schedules.length} schedules');
        return right(schedules);
      } else {
        final errorMessage =
            response.data['message'] ?? 'Failed to fetch today\'s schedules';
        final errorCode = response.data['code'] ?? 'fetch_schedules_failed';
        Logger.warning('Failed to fetch today\'s schedules: $errorMessage');
        return left(Failure(message: errorMessage, code: errorCode));
      }
    } on DioException catch (e) {
      return _handleDioError(e);
    } catch (e) {
      Logger.error('Error in getTodaySchedules: $e', error: e);
      debugPrint('Error in getTodaySchedules: $e');
      return left(Failure(message: 'Server error', code: 'server_error'));
    }
  }

  @override
  Future<Either<Failure, List<ScheduleEntity>>> getSchedulesByDay(
      String dayOfWeek) async {
    try {
      Logger.info('Fetching schedules for day: $dayOfWeek');
      final response = await _apiClient.get(
        ApiConfig.schedulesByDay,
        queryParameters: {'day_of_week': dayOfWeek.toLowerCase()},
      );

      if (response.statusCode == 200) {
        final responseData = response.data;
        final schedulesData =
            responseData['schedules'] ?? responseData['data'] ?? [];

        final schedules = (schedulesData as List)
            .map((json) => ScheduleModel.fromJson(json).toDomain())
            .toList();

        Logger.info('Successfully fetched ${schedules.length} schedules');
        return right(schedules);
      } else {
        final errorMessage =
            response.data['message'] ?? 'Failed to fetch schedules';
        final errorCode = response.data['code'] ?? 'fetch_schedules_failed';
        Logger.warning('Failed to fetch schedules: $errorMessage');
        return left(Failure(message: errorMessage, code: errorCode));
      }
    } on DioException catch (e) {
      return _handleDioError(e);
    } catch (e) {
      Logger.error('Error in getSchedulesByDay: $e', error: e);
      debugPrint('Error in getSchedulesByDay: $e');
      return left(Failure(message: 'Server error', code: 'server_error'));
    }
  }

  @override
  Future<Either<Failure, ScheduleEntity>> getScheduleById(
      String scheduleId) async {
    try {
      Logger.info('Fetching schedule by ID: $scheduleId');
      final response = await _apiClient.get(
        ApiConfig.scheduleById(scheduleId),
      );

      if (response.statusCode == 200) {
        final responseData = response.data;
        final scheduleData =
            responseData['schedule'] ?? responseData['data'] ?? responseData;

        final schedule = ScheduleModel.fromJson(scheduleData).toDomain();
        Logger.info('Successfully fetched schedule');
        return right(schedule);
      } else {
        final errorMessage =
            response.data['message'] ?? 'Failed to fetch schedule';
        final errorCode = response.data['code'] ?? 'fetch_schedule_failed';
        Logger.warning('Failed to fetch schedule: $errorMessage');
        return left(Failure(message: errorMessage, code: errorCode));
      }
    } on DioException catch (e) {
      return _handleDioError(e);
    } catch (e) {
      Logger.error('Error in getScheduleById: $e', error: e);
      debugPrint('Error in getScheduleById: $e');
      return left(Failure(message: 'Server error', code: 'server_error'));
    }
  }

  @override
  Future<Either<Failure, ScheduleEntity>> createSchedule({
    required String subjectId,
    required String teacherId,
    required String classId,
    required String dayOfWeek,
    required String startTime,
    required String endTime,
    required String room,
    required String type,
  }) async {
    try {
      Logger.info('Creating new schedule');
      final response = await _apiClient.post(
        ApiConfig.schedules,
        data: {
          'subject_id': subjectId,
          'teacher_id': teacherId,
          'class_id': classId,
          'day_of_week': dayOfWeek.toLowerCase(),
          'start_time': startTime,
          'end_time': endTime,
          'room': room,
          'type': type,
        },
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
        final responseData = response.data;
        final scheduleData =
            responseData['schedule'] ?? responseData['data'] ?? responseData;

        final schedule = ScheduleModel.fromJson(scheduleData).toDomain();
        Logger.info('Successfully created schedule');
        return right(schedule);
      } else {
        final errorMessage =
            response.data['message'] ?? 'Failed to create schedule';
        final errorCode = response.data['code'] ?? 'create_schedule_failed';
        Logger.warning('Failed to create schedule: $errorMessage');
        return left(Failure(message: errorMessage, code: errorCode));
      }
    } on DioException catch (e) {
      return _handleDioError(e);
    } catch (e) {
      Logger.error('Error in createSchedule: $e', error: e);
      debugPrint('Error in createSchedule: $e');
      return left(Failure(message: 'Server error', code: 'server_error'));
    }
  }

  @override
  Future<Either<Failure, ScheduleEntity>> updateSchedule({
    required String scheduleId,
    String? subjectId,
    String? teacherId,
    String? classId,
    String? dayOfWeek,
    String? startTime,
    String? endTime,
    String? room,
    String? type,
    bool? isActive,
  }) async {
    try {
      Logger.info('Updating schedule: $scheduleId');
      final updateData = <String, dynamic>{};

      if (subjectId != null) updateData['subject_id'] = subjectId;
      if (teacherId != null) updateData['teacher_id'] = teacherId;
      if (classId != null) updateData['class_id'] = classId;
      if (dayOfWeek != null) {
        updateData['day_of_week'] = dayOfWeek.toLowerCase();
      }
      if (startTime != null) updateData['start_time'] = startTime;
      if (endTime != null) updateData['end_time'] = endTime;
      if (room != null) updateData['room'] = room;
      if (type != null) updateData['type'] = type;
      if (isActive != null) updateData['is_active'] = isActive;

      final response = await _apiClient.put(
        ApiConfig.scheduleById(scheduleId),
        data: updateData,
      );

      if (response.statusCode == 200) {
        final responseData = response.data;
        final scheduleData =
            responseData['schedule'] ?? responseData['data'] ?? responseData;

        final schedule = ScheduleModel.fromJson(scheduleData).toDomain();
        Logger.info('Successfully updated schedule');
        return right(schedule);
      } else {
        final errorMessage =
            response.data['message'] ?? 'Failed to update schedule';
        final errorCode = response.data['code'] ?? 'update_schedule_failed';
        Logger.warning('Failed to update schedule: $errorMessage');
        return left(Failure(message: errorMessage, code: errorCode));
      }
    } on DioException catch (e) {
      return _handleDioError(e);
    } catch (e) {
      Logger.error('Error in updateSchedule: $e', error: e);
      debugPrint('Error in updateSchedule: $e');
      return left(Failure(message: 'Server error', code: 'server_error'));
    }
  }

  @override
  Future<Either<Failure, Unit>> deleteSchedule(String scheduleId) async {
    try {
      Logger.info('Deleting schedule: $scheduleId');
      final response = await _apiClient.delete(
        ApiConfig.scheduleById(scheduleId),
      );

      if (response.statusCode == 200 || response.statusCode == 204) {
        Logger.info('Successfully deleted schedule: $scheduleId');
        return right(unit);
      } else {
        final errorMessage =
            response.data['message'] ?? 'Failed to delete schedule';
        final errorCode = response.data['code'] ?? 'delete_schedule_failed';
        Logger.warning('Failed to delete schedule: $errorMessage');
        return left(Failure(message: errorMessage, code: errorCode));
      }
    } on DioException catch (e) {
      return _handleDioError(e);
    } catch (e) {
      Logger.error('Error in deleteSchedule: $e', error: e);
      debugPrint('Error in deleteSchedule: $e');
      return left(Failure(message: 'Server error', code: 'server_error'));
    }
  }

  Future<Either<Failure, CurrentActiveScheduleEntity>>
      getCurrentActiveSchedule({
    required String userId,
  }) async {
    try {
      Logger.info('Fetching current active schedule for user: $userId');
      final response = await _apiClient.get(
        ApiConfig.schedulesCurrentActive,
        queryParameters: {'user_id': userId},
      );

      if (response.statusCode == 200) {
        final responseData = response.data;
        final scheduleData =
            responseData['schedule'] ?? responseData['data'] ?? responseData;

        final schedule = CurrentActiveScheduleEntity(
          scheduleId: scheduleData['schedule_id'] ?? scheduleData['id'] ?? '',
          subjectId: scheduleData['subject_id'] ?? '',
          subjectName: scheduleData['subject_name'] ?? '',
          subjectCode: scheduleData['subject_code'] ?? '',
          classId: scheduleData['class_id'] ?? '',
          className: scheduleData['class_name'] ?? '',
          classCode: scheduleData['class_code'] ?? '',
          teacherId: scheduleData['teacher_id'] ?? '',
          teacherName: scheduleData['teacher_name'] ?? '',
          dayOfWeek: scheduleData['day_of_week'] ?? '',
          startTime: scheduleData['start_time'] ?? '',
          endTime: scheduleData['end_time'] ?? '',
          room: scheduleData['room'] ?? '',
          type: scheduleData['type'] ?? '',
          isCurrentlyActive: scheduleData['is_currently_active'] ?? false,
          status: scheduleData['status'] ?? 'no_schedule',
          nextStartTime: scheduleData['next_start_time'] != null
              ? DateTime.parse(scheduleData['next_start_time'])
              : null,
          nextEndTime: scheduleData['next_end_time'] != null
              ? DateTime.parse(scheduleData['next_end_time'])
              : null,
          nextSubjectName: scheduleData['next_subject_name'],
          nextClassName: scheduleData['next_class_name'],
          nextRoom: scheduleData['next_room'],
        );

        Logger.info('Successfully fetched current active schedule');
        return right(schedule);
      } else {
        final errorMessage =
            response.data['message'] ?? 'Failed to get current active schedule';
        final errorCode = response.data['code'] ?? 'fetch_schedule_failed';
        Logger.warning('Failed to get current active schedule: $errorMessage');
        return left(Failure(message: errorMessage, code: errorCode));
      }
    } on DioException catch (e) {
      return _handleDioError(e);
    } catch (e) {
      Logger.error('Error in getCurrentActiveSchedule: $e', error: e);
      debugPrint('Error in getCurrentActiveSchedule: $e');
      return left(Failure(
        message: 'Failed to get current active schedule',
        code: 'server_error',
      ));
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
            code: 'schedule_not_found',
            details: 'Schedule not found',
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
        return 'Schedule not found';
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
        return 'Unknown error';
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
        return 'schedule_not_found';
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
