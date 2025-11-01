import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import '../../core/config/api_config.dart';
import '../../core/network/api_client.dart';
import '../../core/utils/logger.dart';
import '../../domain/entities/attendance_entity.dart';
import '../../domain/entities/attendance_analytics_entity.dart';
import '../../domain/entities/attendance_report_entity.dart';
import '../../domain/entities/attendance_notification_entity.dart';
import '../../domain/failures/failure.dart';
import '../../domain/repositories/attendance_repository.dart';
import '../models/attendance_model.dart';
import '../models/attendance_analytics_model.dart';
import '../models/attendance_report_model.dart';
import '../models/attendance_notification_model.dart';

class AttendanceRepositoryEnhanced implements IAttendanceRepository {
  final ApiClient _apiClient;

  AttendanceRepositoryEnhanced(this._apiClient);

  @override
  Future<Either<Failure, AttendanceEntity>> createAttendance({
    required String userId,
    required String subjectId,
    required String scheduleId,
    required double latitude,
    required double longitude,
    String? faceId,
    String? notes,
    Map<String, dynamic>? deviceInfo,
    String? ipAddress,
    double? locationAccuracy,
    bool isManual = false,
    String? approvedBy,
  }) async {
    try {
      Logger.info(
          'Creating enhanced attendance for user: $userId, subject: $subjectId, schedule: $scheduleId');

      final requestData = {
        'user_id': userId,
        'subject_id': subjectId,
        'schedule_id': scheduleId,
        'latitude': latitude,
        'longitude': longitude,
        if (faceId != null) 'face_id': faceId,
        if (notes != null) 'notes': notes,
        if (deviceInfo != null) 'device_info': deviceInfo,
        if (ipAddress != null) 'ip_address': ipAddress,
        if (locationAccuracy != null) 'location_accuracy': locationAccuracy,
        'is_manual': isManual,
        if (approvedBy != null) 'approved_by': approvedBy,
      };

      final response = await _apiClient.post(
        ApiConfig.attendance,
        data: requestData,
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
        final responseData = response.data;
        final attendanceData =
            responseData['attendance'] ?? responseData['data'] ?? responseData;
        final attendance = AttendanceModel.fromJson(attendanceData).toDomain();
        Logger.info(
            'Attendance created successfully with ID: ${attendance.id}');
        return right(attendance);
      } else {
        final errorMessage =
            response.data['message'] ?? 'Failed to create attendance';
        final errorCode = response.data['code'] ?? 'attendance_creation_failed';
        Logger.warning('Failed to create attendance: $errorMessage');
        return left(Failure(message: errorMessage, code: errorCode));
      }
    } on DioException catch (e) {
      return _handleDioError(e);
    } catch (e) {
      Logger.error('Error in createAttendance: $e', error: e);
      debugPrint('Error in createAttendance: $e');
      return left(Failure(
        message: 'Failed to create attendance',
        code: 'server_error',
      ));
    }
  }

  @override
  Future<Either<Failure, AttendanceEntity>> updateAttendance({
    required String attendanceId,
    DateTime? checkOutTime,
    String? status,
    String? notes,
  }) async {
    try {
      Logger.info('Updating attendance: $attendanceId');

      final requestData = <String, dynamic>{};
      if (checkOutTime != null) {
        requestData['check_out_time'] = checkOutTime.toIso8601String();
      }
      if (status != null) {
        requestData['status'] = status;
      }
      if (notes != null) {
        requestData['notes'] = notes;
      }

      final response = await _apiClient.put(
        ApiConfig.attendanceById(attendanceId),
        data: requestData,
      );

      if (response.statusCode == 200) {
        final responseData = response.data;
        final attendanceData =
            responseData['attendance'] ?? responseData['data'] ?? responseData;
        final attendance = AttendanceModel.fromJson(attendanceData).toDomain();
        Logger.info('Attendance updated successfully: $attendanceId');
        return right(attendance);
      } else {
        final errorMessage =
            response.data['message'] ?? 'Failed to update attendance';
        final errorCode = response.data['code'] ?? 'attendance_update_failed';
        Logger.warning('Failed to update attendance: $errorMessage');
        return left(Failure(message: errorMessage, code: errorCode));
      }
    } on DioException catch (e) {
      return _handleDioError(e);
    } catch (e) {
      Logger.error('Error in updateAttendance: $e', error: e);
      debugPrint('Error in updateAttendance: $e');
      return left(Failure(
        message: 'Failed to update attendance',
        code: 'server_error',
      ));
    }
  }

  @override
  Future<Either<Failure, AttendanceEntity>> getAttendanceById(
      String attendanceId) async {
    try {
      Logger.info('Fetching attendance by ID: $attendanceId');

      final response = await _apiClient.get(
        ApiConfig.attendanceById(attendanceId),
      );

      if (response.statusCode == 200) {
        final responseData = response.data;
        final attendanceData =
            responseData['attendance'] ?? responseData['data'] ?? responseData;
        final attendance = AttendanceModel.fromJson(attendanceData).toDomain();
        return right(attendance);
      } else {
        final errorMessage = response.data['message'] ?? 'Attendance not found';
        final errorCode = response.data['code'] ?? 'attendance_not_found';
        Logger.warning('Attendance not found: $attendanceId');
        return left(Failure(message: errorMessage, code: errorCode));
      }
    } on DioException catch (e) {
      return _handleDioError(e);
    } catch (e) {
      Logger.error('Error in getAttendanceById: $e', error: e);
      debugPrint('Error in getAttendanceById: $e');
      return left(Failure(
        message: 'Failed to get attendance record',
        code: 'server_error',
      ));
    }
  }

  @override
  Future<Either<Failure, List<AttendanceEntity>>> getAttendanceByUser({
    required String userId,
    DateTime? startDate,
    DateTime? endDate,
  }) async {
    try {
      Logger.info('Getting attendance records for user: $userId');

      final queryParams = <String, dynamic>{
        'user_id': userId,
      };
      if (startDate != null) {
        queryParams['start_date'] = startDate.toIso8601String();
      }
      if (endDate != null) {
        queryParams['end_date'] = endDate.toIso8601String();
      }

      final response = await _apiClient.get(
        ApiConfig.attendanceByUser,
        queryParameters: queryParams,
      );

      if (response.statusCode == 200) {
        final responseData = response.data;
        final attendancesList = responseData['attendances'] ??
            responseData['data'] ??
            responseData['attendance'] ??
            [];

        final attendances = (attendancesList as List)
            .map((json) => AttendanceModel.fromJson(json).toDomain())
            .toList();

        Logger.info(
            'Retrieved ${attendances.length} attendance records for user: $userId');
        return right(attendances);
      } else {
        final errorMessage =
            response.data['message'] ?? 'Failed to get attendance records';
        final errorCode = response.data['code'] ?? 'attendance_fetch_failed';
        return left(Failure(message: errorMessage, code: errorCode));
      }
    } on DioException catch (e) {
      return _handleDioError(e);
    } catch (e) {
      Logger.error('Error in getAttendanceByUser: $e', error: e);
      debugPrint('Error in getAttendanceByUser: $e');
      return left(Failure(
        message: 'Failed to get attendance records',
        code: 'server_error',
      ));
    }
  }

  @override
  Future<Either<Failure, List<AttendanceEntity>>> getAttendanceBySubject({
    required String subjectId,
    DateTime? startDate,
    DateTime? endDate,
  }) async {
    try {
      Logger.info('Getting attendance records for subject: $subjectId');

      final queryParams = <String, dynamic>{
        'subject_id': subjectId,
      };
      if (startDate != null) {
        queryParams['start_date'] = startDate.toIso8601String();
      }
      if (endDate != null) {
        queryParams['end_date'] = endDate.toIso8601String();
      }

      final response = await _apiClient.get(
        ApiConfig.attendanceBySubject,
        queryParameters: queryParams,
      );

      if (response.statusCode == 200) {
        final responseData = response.data;
        final attendancesList = responseData['attendances'] ??
            responseData['data'] ??
            responseData['attendance'] ??
            [];

        final attendances = (attendancesList as List)
            .map((json) => AttendanceModel.fromJson(json).toDomain())
            .toList();

        return right(attendances);
      } else {
        final errorMessage =
            response.data['message'] ?? 'Failed to get attendance records';
        final errorCode = response.data['code'] ?? 'attendance_fetch_failed';
        return left(Failure(message: errorMessage, code: errorCode));
      }
    } on DioException catch (e) {
      return _handleDioError(e);
    } catch (e) {
      Logger.error('Error in getAttendanceBySubject: $e', error: e);
      debugPrint('Error in getAttendanceBySubject: $e');
      return left(Failure(
        message: 'Failed to get attendance records',
        code: 'server_error',
      ));
    }
  }

  @override
  Future<Either<Failure, List<AttendanceEntity>>> getAttendanceBySchedule({
    required String scheduleId,
    DateTime? date,
  }) async {
    try {
      Logger.info('Getting attendance records for schedule: $scheduleId');

      final queryParams = <String, dynamic>{
        'schedule_id': scheduleId,
      };
      if (date != null) {
        queryParams['date'] = date.toIso8601String();
      }

      final response = await _apiClient.get(
        ApiConfig.attendanceBySchedule,
        queryParameters: queryParams,
      );

      if (response.statusCode == 200) {
        final responseData = response.data;
        final attendancesList = responseData['attendances'] ??
            responseData['data'] ??
            responseData['attendance'] ??
            [];

        final attendances = (attendancesList as List)
            .map((json) => AttendanceModel.fromJson(json).toDomain())
            .toList();

        return right(attendances);
      } else {
        final errorMessage =
            response.data['message'] ?? 'Failed to get attendance records';
        final errorCode = response.data['code'] ?? 'attendance_fetch_failed';
        return left(Failure(message: errorMessage, code: errorCode));
      }
    } on DioException catch (e) {
      return _handleDioError(e);
    } catch (e) {
      Logger.error('Error in getAttendanceBySchedule: $e', error: e);
      debugPrint('Error in getAttendanceBySchedule: $e');
      return left(Failure(
        message: 'Failed to get attendance records',
        code: 'server_error',
      ));
    }
  }

  @override
  Future<Either<Failure, List<AttendanceEntity>>> getTodayAttendance({
    required String userId,
  }) async {
    try {
      Logger.info('Getting today\'s attendance for user: $userId');

      final response = await _apiClient.get(
        ApiConfig.attendanceToday,
        queryParameters: {'user_id': userId},
      );

      if (response.statusCode == 200) {
        final responseData = response.data;
        final attendancesList = responseData['attendances'] ??
            responseData['data'] ??
            responseData['attendance'] ??
            [];

        final attendances = (attendancesList as List)
            .map((json) => AttendanceModel.fromJson(json).toDomain())
            .toList();

        return right(attendances);
      } else {
        final errorMessage =
            response.data['message'] ?? 'Failed to get today\'s attendance';
        final errorCode = response.data['code'] ?? 'attendance_fetch_failed';
        return left(Failure(message: errorMessage, code: errorCode));
      }
    } on DioException catch (e) {
      return _handleDioError(e);
    } catch (e) {
      Logger.error('Error in getTodayAttendance: $e', error: e);
      debugPrint('Error in getTodayAttendance: $e');
      return left(Failure(
        message: 'Failed to get today\'s attendance',
        code: 'server_error',
      ));
    }
  }

  @override
  Future<Either<Failure, bool>> checkAttendanceExists({
    required String userId,
    required String scheduleId,
    required DateTime date,
  }) async {
    try {
      final response = await _apiClient.get(
        ApiConfig.attendanceCheckExists,
        queryParameters: {
          'user_id': userId,
          'schedule_id': scheduleId,
          'date': date.toIso8601String(),
        },
      );

      if (response.statusCode == 200) {
        final responseData = response.data;
        final exists = responseData['exists'] ?? responseData['data'] ?? false;
        return right(exists as bool);
      } else {
        final errorMessage =
            response.data['message'] ?? 'Failed to check attendance existence';
        final errorCode = response.data['code'] ?? 'attendance_check_failed';
        return left(Failure(message: errorMessage, code: errorCode));
      }
    } on DioException catch (e) {
      return _handleDioError(e);
    } catch (e) {
      Logger.error('Error in checkAttendanceExists: $e', error: e);
      debugPrint('Error in checkAttendanceExists: $e');
      return left(Failure(
        message: 'Failed to check attendance existence',
        code: 'server_error',
      ));
    }
  }

  // Analytics operations
  @override
  Future<Either<Failure, AttendanceAnalyticsEntity>> calculateUserAnalytics({
    required String userId,
    required String subjectId,
    required String classId,
    required DateTime date,
  }) async {
    try {
      Logger.info(
          'Calculating user analytics for user: $userId, subject: $subjectId, class: $classId, date: $date');

      final response = await _apiClient.post(
        ApiConfig.attendanceAnalyticsCalculate,
        data: {
          'user_id': userId,
          'subject_id': subjectId,
          'class_id': classId,
          'date': date.toIso8601String().split('T')[0],
        },
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
        final responseData = response.data;
        final analyticsData =
            responseData['analytics'] ?? responseData['data'] ?? responseData;
        final analytics =
            AttendanceAnalyticsModel.fromJson(analyticsData).toDomain();
        Logger.info('Analytics calculated successfully');
        return right(analytics);
      } else {
        final errorMessage =
            response.data['message'] ?? 'Failed to calculate analytics';
        final errorCode =
            response.data['code'] ?? 'analytics_calculation_failed';
        return left(Failure(message: errorMessage, code: errorCode));
      }
    } on DioException catch (e) {
      return _handleDioError(e);
    } catch (e) {
      Logger.error('Error in calculateUserAnalytics: $e', error: e);
      debugPrint('Error in calculateUserAnalytics: $e');
      return left(Failure(
        message: 'Failed to calculate analytics',
        code: 'server_error',
      ));
    }
  }

  @override
  Future<Either<Failure, List<AttendanceAnalyticsEntity>>> getUserAnalytics({
    required String userId,
    DateTime? startDate,
    DateTime? endDate,
  }) async {
    try {
      Logger.info('Getting user analytics for user: $userId');

      final queryParams = <String, dynamic>{
        'user_id': userId,
      };
      if (startDate != null) {
        queryParams['start_date'] = startDate.toIso8601String().split('T')[0];
      }
      if (endDate != null) {
        queryParams['end_date'] = endDate.toIso8601String().split('T')[0];
      }

      final response = await _apiClient.get(
        ApiConfig.attendanceAnalyticsUser,
        queryParameters: queryParams,
      );

      if (response.statusCode == 200) {
        final responseData = response.data;
        final analyticsList =
            responseData['analytics'] ?? responseData['data'] ?? [];

        final analytics = (analyticsList as List)
            .map((json) => AttendanceAnalyticsModel.fromJson(json).toDomain())
            .toList();

        return right(analytics);
      } else {
        final errorMessage =
            response.data['message'] ?? 'Failed to get user analytics';
        final errorCode = response.data['code'] ?? 'analytics_fetch_failed';
        return left(Failure(message: errorMessage, code: errorCode));
      }
    } on DioException catch (e) {
      return _handleDioError(e);
    } catch (e) {
      Logger.error('Error in getUserAnalytics: $e', error: e);
      debugPrint('Error in getUserAnalytics: $e');
      return left(Failure(
        message: 'Failed to get user analytics',
        code: 'server_error',
      ));
    }
  }

  @override
  Future<Either<Failure, List<AttendanceAnalyticsEntity>>> getClassAnalytics({
    required String classId,
    required String subjectId,
    DateTime? startDate,
    DateTime? endDate,
  }) async {
    try {
      Logger.info(
          'Getting class analytics for class: $classId, subject: $subjectId');

      final queryParams = <String, dynamic>{
        'class_id': classId,
        'subject_id': subjectId,
      };
      if (startDate != null) {
        queryParams['start_date'] = startDate.toIso8601String().split('T')[0];
      }
      if (endDate != null) {
        queryParams['end_date'] = endDate.toIso8601String().split('T')[0];
      }

      final response = await _apiClient.get(
        ApiConfig.attendanceAnalyticsClass,
        queryParameters: queryParams,
      );

      if (response.statusCode == 200) {
        final responseData = response.data;
        final analyticsList =
            responseData['analytics'] ?? responseData['data'] ?? [];

        final analytics = (analyticsList as List)
            .map((json) => AttendanceAnalyticsModel.fromJson(json).toDomain())
            .toList();

        return right(analytics);
      } else {
        final errorMessage =
            response.data['message'] ?? 'Failed to get class analytics';
        final errorCode = response.data['code'] ?? 'analytics_fetch_failed';
        return left(Failure(message: errorMessage, code: errorCode));
      }
    } on DioException catch (e) {
      return _handleDioError(e);
    } catch (e) {
      Logger.error('Error in getClassAnalytics: $e', error: e);
      debugPrint('Error in getClassAnalytics: $e');
      return left(Failure(
        message: 'Failed to get class analytics',
        code: 'server_error',
      ));
    }
  }

  // Report operations
  @override
  Future<Either<Failure, AttendanceReportEntity>> generateReport({
    required AttendanceReportType reportType,
    required Map<String, dynamic> filters,
    required String generatedBy,
  }) async {
    try {
      Logger.info('Generating report of type: ${reportType.name}');

      final response = await _apiClient.post(
        ApiConfig.attendanceReportsGenerate,
        data: {
          'report_type': reportType.name,
          'filters': filters,
          'generated_by': generatedBy,
        },
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
        final responseData = response.data;
        final reportData =
            responseData['report'] ?? responseData['data'] ?? responseData;
        final report = AttendanceReportModel.fromJson(reportData).toDomain();
        Logger.info('Report generated successfully with ID: ${report.id}');
        return right(report);
      } else {
        final errorMessage =
            response.data['message'] ?? 'Failed to generate report';
        final errorCode = response.data['code'] ?? 'report_generation_failed';
        return left(Failure(message: errorMessage, code: errorCode));
      }
    } on DioException catch (e) {
      return _handleDioError(e);
    } catch (e) {
      Logger.error('Error in generateReport: $e', error: e);
      debugPrint('Error in generateReport: $e');
      return left(Failure(
        message: 'Failed to generate report',
        code: 'server_error',
      ));
    }
  }

  @override
  Future<Either<Failure, List<AttendanceReportEntity>>> getUserReports({
    required String userId,
    AttendanceReportType? reportType,
    int? limit,
    int? offset,
  }) async {
    try {
      Logger.info('Getting user reports for user: $userId');

      final queryParams = <String, dynamic>{
        'user_id': userId,
      };
      if (reportType != null) {
        queryParams['report_type'] = reportType.name;
      }
      if (limit != null) {
        queryParams['limit'] = limit;
      }
      if (offset != null) {
        queryParams['offset'] = offset;
      }

      final response = await _apiClient.get(
        ApiConfig.attendanceReportsUser,
        queryParameters: queryParams,
      );

      if (response.statusCode == 200) {
        final responseData = response.data;
        final reportsList =
            responseData['reports'] ?? responseData['data'] ?? [];

        final reports = (reportsList as List)
            .map((json) => AttendanceReportModel.fromJson(json).toDomain())
            .toList();

        return right(reports);
      } else {
        final errorMessage =
            response.data['message'] ?? 'Failed to get user reports';
        final errorCode = response.data['code'] ?? 'reports_fetch_failed';
        return left(Failure(message: errorMessage, code: errorCode));
      }
    } on DioException catch (e) {
      return _handleDioError(e);
    } catch (e) {
      Logger.error('Error in getUserReports: $e', error: e);
      debugPrint('Error in getUserReports: $e');
      return left(Failure(
        message: 'Failed to get user reports',
        code: 'server_error',
      ));
    }
  }

  @override
  Future<Either<Failure, AttendanceReportEntity>> getReportById(
      String reportId) async {
    try {
      Logger.info('Fetching report by ID: $reportId');

      final response = await _apiClient.get(
        ApiConfig.attendanceReportById(reportId),
      );

      if (response.statusCode == 200) {
        final responseData = response.data;
        final reportData =
            responseData['report'] ?? responseData['data'] ?? responseData;
        final report = AttendanceReportModel.fromJson(reportData).toDomain();
        return right(report);
      } else {
        final errorMessage = response.data['message'] ?? 'Report not found';
        final errorCode = response.data['code'] ?? 'report_not_found';
        Logger.warning('Report not found: $reportId');
        return left(Failure(message: errorMessage, code: errorCode));
      }
    } on DioException catch (e) {
      return _handleDioError(e);
    } catch (e) {
      Logger.error('Error in getReportById: $e', error: e);
      debugPrint('Error in getReportById: $e');
      return left(Failure(
        message: 'Failed to get report',
        code: 'server_error',
      ));
    }
  }

  @override
  Future<Either<Failure, bool>> deleteReport(String reportId) async {
    try {
      Logger.info('Deleting report: $reportId');

      final response = await _apiClient.delete(
        ApiConfig.attendanceReportById(reportId),
      );

      if (response.statusCode == 200 || response.statusCode == 204) {
        Logger.info('Report deleted successfully: $reportId');
        return right(true);
      } else {
        final errorMessage =
            response.data['message'] ?? 'Failed to delete report';
        final errorCode = response.data['code'] ?? 'report_deletion_failed';
        return left(Failure(message: errorMessage, code: errorCode));
      }
    } on DioException catch (e) {
      return _handleDioError(e);
    } catch (e) {
      Logger.error('Error in deleteReport: $e', error: e);
      debugPrint('Error in deleteReport: $e');
      return left(Failure(
        message: 'Failed to delete report',
        code: 'server_error',
      ));
    }
  }

  // Notification operations
  @override
  Future<Either<Failure, AttendanceNotificationEntity>> createNotification({
    required String userId,
    required AttendanceNotificationType type,
    required String title,
    required String message,
    Map<String, dynamic>? data,
  }) async {
    try {
      Logger.info('Creating notification for user: $userId');

      final response = await _apiClient.post(
        ApiConfig.attendanceNotifications,
        data: {
          'user_id': userId,
          'type': type.name,
          'title': title,
          'message': message,
          if (data != null) 'data': data,
        },
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
        final responseData = response.data;
        final notificationData = responseData['notification'] ??
            responseData['data'] ??
            responseData;
        final notification =
            AttendanceNotificationModel.fromJson(notificationData).toDomain();
        Logger.info(
            'Notification created successfully with ID: ${notification.id}');
        return right(notification);
      } else {
        final errorMessage =
            response.data['message'] ?? 'Failed to create notification';
        final errorCode =
            response.data['code'] ?? 'notification_creation_failed';
        return left(Failure(message: errorMessage, code: errorCode));
      }
    } on DioException catch (e) {
      return _handleDioError(e);
    } catch (e) {
      Logger.error('Error in createNotification: $e', error: e);
      debugPrint('Error in createNotification: $e');
      return left(Failure(
        message: 'Failed to create notification',
        code: 'server_error',
      ));
    }
  }

  @override
  Future<Either<Failure, List<AttendanceNotificationEntity>>>
      getUserNotifications({
    required String userId,
    bool? isRead,
    int? limit,
    int? offset,
  }) async {
    try {
      Logger.info('Getting notifications for user: $userId');

      final queryParams = <String, dynamic>{
        'user_id': userId,
      };
      if (isRead != null) {
        queryParams['is_read'] = isRead;
      }
      if (limit != null) {
        queryParams['limit'] = limit;
      }
      if (offset != null) {
        queryParams['offset'] = offset;
      }

      final response = await _apiClient.get(
        ApiConfig.attendanceNotificationsUser,
        queryParameters: queryParams,
      );

      if (response.statusCode == 200) {
        final responseData = response.data;
        final notificationsList =
            responseData['notifications'] ?? responseData['data'] ?? [];

        final notifications = (notificationsList as List)
            .map(
                (json) => AttendanceNotificationModel.fromJson(json).toDomain())
            .toList();

        return right(notifications);
      } else {
        final errorMessage =
            response.data['message'] ?? 'Failed to get notifications';
        final errorCode = response.data['code'] ?? 'notifications_fetch_failed';
        return left(Failure(message: errorMessage, code: errorCode));
      }
    } on DioException catch (e) {
      return _handleDioError(e);
    } catch (e) {
      Logger.error('Error in getUserNotifications: $e', error: e);
      debugPrint('Error in getUserNotifications: $e');
      return left(Failure(
        message: 'Failed to get notifications',
        code: 'server_error',
      ));
    }
  }

  @override
  Future<Either<Failure, bool>> markNotificationAsRead(
      String notificationId) async {
    try {
      Logger.info('Marking notification as read: $notificationId');

      final response = await _apiClient.put(
        ApiConfig.attendanceNotificationsMarkRead,
        data: {'notification_id': notificationId},
      );

      if (response.statusCode == 200) {
        Logger.info('Notification marked as read: $notificationId');
        return right(true);
      } else {
        final errorMessage =
            response.data['message'] ?? 'Failed to mark notification as read';
        final errorCode = response.data['code'] ?? 'notification_update_failed';
        return left(Failure(message: errorMessage, code: errorCode));
      }
    } on DioException catch (e) {
      return _handleDioError(e);
    } catch (e) {
      Logger.error('Error in markNotificationAsRead: $e', error: e);
      debugPrint('Error in markNotificationAsRead: $e');
      return left(Failure(
        message: 'Failed to mark notification as read',
        code: 'server_error',
      ));
    }
  }

  @override
  Future<Either<Failure, bool>> markAllNotificationsAsRead(
      String userId) async {
    try {
      Logger.info('Marking all notifications as read for user: $userId');

      final response = await _apiClient.put(
        ApiConfig.attendanceNotificationsMarkAllRead,
        data: {'user_id': userId},
      );

      if (response.statusCode == 200) {
        Logger.info('All notifications marked as read for user: $userId');
        return right(true);
      } else {
        final errorMessage = response.data['message'] ??
            'Failed to mark all notifications as read';
        final errorCode =
            response.data['code'] ?? 'notifications_update_failed';
        return left(Failure(message: errorMessage, code: errorCode));
      }
    } on DioException catch (e) {
      return _handleDioError(e);
    } catch (e) {
      Logger.error('Error in markAllNotificationsAsRead: $e', error: e);
      debugPrint('Error in markAllNotificationsAsRead: $e');
      return left(Failure(
        message: 'Failed to mark all notifications as read',
        code: 'server_error',
      ));
    }
  }

  @override
  Future<Either<Failure, int>> getUnreadNotificationCount(String userId) async {
    try {
      Logger.info('Getting unread notification count for user: $userId');

      final response = await _apiClient.get(
        ApiConfig.attendanceNotificationsUnreadCount,
        queryParameters: {'user_id': userId},
      );

      if (response.statusCode == 200) {
        final responseData = response.data;
        final count = responseData['count'] ?? responseData['data'] ?? 0;
        Logger.info('Unread notification count for user $userId: $count');
        return right(count as int);
      } else {
        final errorMessage = response.data['message'] ??
            'Failed to get unread notification count';
        final errorCode =
            response.data['code'] ?? 'notification_count_fetch_failed';
        return left(Failure(message: errorMessage, code: errorCode));
      }
    } on DioException catch (e) {
      return _handleDioError(e);
    } catch (e) {
      Logger.error('Error in getUnreadNotificationCount: $e', error: e);
      debugPrint('Error in getUnreadNotificationCount: $e');
      return left(Failure(
        message: 'Failed to get unread notification count',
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
