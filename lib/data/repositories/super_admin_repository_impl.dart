import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import '../../core/config/api_config.dart';
import '../../core/network/api_client.dart';
import '../../core/utils/logger.dart';
import '../../domain/entities/system_analytics_entity.dart';
import '../../domain/entities/system_report_entity.dart';
import '../../domain/entities/system_notification_entity.dart';
import '../../domain/entities/system_audit_log_entity.dart';
import '../../domain/entities/system_dashboard_entity.dart';
import '../../domain/entities/user_entity.dart';
import '../../domain/repositories/super_admin_repository.dart';
import '../../core/utils/failures.dart';
import '../models/system_analytics_model.dart';
import '../models/system_report_model.dart';
import '../models/system_notification_model.dart';
import '../models/system_audit_log_model.dart';
import '../models/system_dashboard_model.dart';
import '../models/user_model.dart';

class SuperAdminRepositoryImpl implements ISuperAdminRepository {
  final ApiClient _apiClient;

  SuperAdminRepositoryImpl(this._apiClient);

  @override
  Future<Either<Failure, SystemAnalyticsEntity>> getSystemAnalytics({
    required DateTime date,
  }) async {
    try {
      Logger.info(
          'Getting system analytics for date: ${date.toIso8601String().split('T')[0]}');
      final dateStr = date.toIso8601String().split('T')[0];
      final response = await _apiClient.get(
        ApiConfig.systemAnalytics,
        queryParameters: {'date': dateStr},
      );

      if (response.statusCode == 200) {
        final responseData = response.data;
        final analyticsData =
            responseData['analytics'] ?? responseData['data'] ?? responseData;

        final model = SystemAnalyticsModel.fromJson(analyticsData);
        Logger.info('Successfully retrieved system analytics');
        return Right(model.toEntity());
      } else {
        final errorMessage =
            response.data['message'] ?? 'Failed to get system analytics';
        final errorCode = response.data['code'] ?? 'fetch_analytics_failed';
        Logger.warning('Failed to get system analytics: $errorMessage');
        return Left(Failure(message: errorMessage, code: errorCode));
      }
    } on DioException catch (e) {
      return _handleDioError(e);
    } catch (e) {
      Logger.error('Error in getSystemAnalytics: $e', error: e);
      debugPrint('Error in getSystemAnalytics: $e');
      return Left(Failure(message: 'Server error', code: 'server_error'));
    }
  }

  @override
  Future<Either<Failure, List<SystemAnalyticsEntity>>>
      getSystemAnalyticsByDateRange({
    required DateTime startDate,
    required DateTime endDate,
  }) async {
    try {
      Logger.info(
          'Getting system analytics by date range: $startDate to $endDate');
      final startDateStr = startDate.toIso8601String().split('T')[0];
      final endDateStr = endDate.toIso8601String().split('T')[0];
      final response = await _apiClient.get(
        ApiConfig.systemAnalyticsByDateRange,
        queryParameters: {
          'start_date': startDateStr,
          'end_date': endDateStr,
        },
      );

      if (response.statusCode == 200) {
        final responseData = response.data;
        final analyticsList =
            responseData['analytics'] ?? responseData['data'] ?? [];

        final models = (analyticsList as List)
            .map((json) => SystemAnalyticsModel.fromJson(json))
            .toList();
        Logger.info('Successfully retrieved system analytics by date range');
        return right(models.map((model) => model.toEntity()).toList());
      } else {
        final errorMessage = response.data['message'] ??
            'Failed to get system analytics by date range';
        final errorCode = response.data['code'] ?? 'fetch_analytics_failed';
        Logger.warning('Failed to get system analytics: $errorMessage');
        return Left(Failure(message: errorMessage, code: errorCode));
      }
    } on DioException catch (e) {
      return _handleDioError(e);
    } catch (e) {
      Logger.error('Error in getSystemAnalyticsByDateRange: $e', error: e);
      debugPrint('Error in getSystemAnalyticsByDateRange: $e');
      return Left(Failure(message: 'Server error', code: 'server_error'));
    }
  }

  @override
  Future<Either<Failure, SystemAnalyticsEntity>> calculateSystemAnalytics({
    required DateTime date,
  }) async {
    try {
      Logger.info(
          'Calculating system analytics for date: ${date.toIso8601String().split('T')[0]}');
      final dateStr = date.toIso8601String().split('T')[0];
      final response = await _apiClient.post(
        ApiConfig.systemAnalyticsCalculate,
        data: {'date': dateStr},
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
        final responseData = response.data;
        final analyticsData =
            responseData['analytics'] ?? responseData['data'] ?? responseData;

        final model = SystemAnalyticsModel.fromJson(analyticsData);
        Logger.info('Successfully calculated system analytics');
        return Right(model.toEntity());
      } else {
        final errorMessage =
            response.data['message'] ?? 'Failed to calculate system analytics';
        final errorCode = response.data['code'] ?? 'calculate_analytics_failed';
        Logger.warning('Failed to calculate system analytics: $errorMessage');
        return Left(Failure(message: errorMessage, code: errorCode));
      }
    } on DioException catch (e) {
      return _handleDioError(e);
    } catch (e) {
      Logger.error('Error in calculateSystemAnalytics: $e', error: e);
      debugPrint('Error in calculateSystemAnalytics: $e');
      return Left(Failure(message: 'Server error', code: 'server_error'));
    }
  }

  @override
  Future<Either<Failure, SystemDashboardEntity>> getSystemDashboard() async {
    try {
      Logger.info('Getting system dashboard');
      final response = await _apiClient.get(ApiConfig.systemDashboard);

      if (response.statusCode == 200) {
        final responseData = response.data;
        final dashboardData =
            responseData['dashboard'] ?? responseData['data'] ?? responseData;

        final model = SystemDashboardModel.fromJson(dashboardData);
        Logger.info('Successfully retrieved system dashboard');
        return Right(model.toEntity());
      } else {
        final errorMessage =
            response.data['message'] ?? 'Failed to get system dashboard';
        final errorCode = response.data['code'] ?? 'fetch_dashboard_failed';
        Logger.warning('Failed to get system dashboard: $errorMessage');
        return Left(Failure(message: errorMessage, code: errorCode));
      }
    } on DioException catch (e) {
      return _handleDioError(e);
    } catch (e) {
      Logger.error('Error in getSystemDashboard: $e', error: e);
      debugPrint('Error in getSystemDashboard: $e');
      return Left(Failure(message: 'Server error', code: 'server_error'));
    }
  }

  @override
  Future<Either<Failure, SystemDashboardEntity>> getSystemDashboardByDateRange({
    required DateTime startDate,
    required DateTime endDate,
  }) async {
    try {
      Logger.info(
          'Getting system dashboard by date range: $startDate to $endDate');
      final startDateStr = startDate.toIso8601String().split('T')[0];
      final endDateStr = endDate.toIso8601String().split('T')[0];
      final response = await _apiClient.get(
        ApiConfig.systemDashboardByDateRange,
        queryParameters: {
          'start_date': startDateStr,
          'end_date': endDateStr,
        },
      );

      if (response.statusCode == 200) {
        final responseData = response.data;
        final dashboardData =
            responseData['dashboard'] ?? responseData['data'] ?? responseData;

        final model = SystemDashboardModel.fromJson(dashboardData);
        Logger.info('Successfully retrieved system dashboard by date range');
        return Right(model.toEntity());
      } else {
        final errorMessage = response.data['message'] ??
            'Failed to get system dashboard by date range';
        final errorCode = response.data['code'] ?? 'fetch_dashboard_failed';
        Logger.warning('Failed to get system dashboard: $errorMessage');
        return Left(Failure(message: errorMessage, code: errorCode));
      }
    } on DioException catch (e) {
      return _handleDioError(e);
    } catch (e) {
      Logger.error('Error in getSystemDashboardByDateRange: $e', error: e);
      debugPrint('Error in getSystemDashboardByDateRange: $e');
      return Left(Failure(message: 'Server error', code: 'server_error'));
    }
  }

  @override
  Future<Either<Failure, SystemReportEntity>> generateSystemReport({
    required String title,
    required String description,
    required String reportType,
    required Map<String, dynamic> filters,
  }) async {
    try {
      Logger.info('Generating system report: $title');
      final response = await _apiClient.post(
        ApiConfig.systemReportsGenerate,
        data: {
          'title': title,
          'description': description,
          'report_type': reportType,
          'filters': filters,
        },
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
        final responseData = response.data;
        final reportData =
            responseData['report'] ?? responseData['data'] ?? responseData;

        final model = SystemReportModel.fromJson(reportData);
        Logger.info('Successfully generated system report');
        return Right(model.toEntity());
      } else {
        final errorMessage =
            response.data['message'] ?? 'Failed to generate system report';
        final errorCode = response.data['code'] ?? 'generate_report_failed';
        Logger.warning('Failed to generate system report: $errorMessage');
        return Left(Failure(message: errorMessage, code: errorCode));
      }
    } on DioException catch (e) {
      return _handleDioError(e);
    } catch (e) {
      Logger.error('Error in generateSystemReport: $e', error: e);
      debugPrint('Error in generateSystemReport: $e');
      return Left(Failure(message: 'Server error', code: 'server_error'));
    }
  }

  @override
  Future<Either<Failure, List<SystemReportEntity>>> getSystemReports({
    int? limit,
    int? offset,
    String? reportType,
  }) async {
    try {
      Logger.info('Getting system reports: $reportType');
      final queryParams = <String, dynamic>{};
      if (limit != null) queryParams['limit'] = limit;
      if (offset != null) queryParams['offset'] = offset;
      if (reportType != null) queryParams['report_type'] = reportType;

      final response = await _apiClient.get(
        ApiConfig.systemReports,
        queryParameters: queryParams,
      );

      if (response.statusCode == 200) {
        final responseData = response.data;
        final reportsList =
            responseData['reports'] ?? responseData['data'] ?? [];

        final models = (reportsList as List)
            .map((json) => SystemReportModel.fromJson(json))
            .toList();
        Logger.info('Successfully retrieved system reports');
        return right(models.map((model) => model.toEntity()).toList());
      } else {
        final errorMessage =
            response.data['message'] ?? 'Failed to get system reports';
        final errorCode = response.data['code'] ?? 'fetch_reports_failed';
        Logger.warning('Failed to get system reports: $errorMessage');
        return Left(Failure(message: errorMessage, code: errorCode));
      }
    } on DioException catch (e) {
      return _handleDioError(e);
    } catch (e) {
      Logger.error('Error in getSystemReports: $e', error: e);
      debugPrint('Error in getSystemReports: $e');
      return Left(Failure(message: 'Server error', code: 'server_error'));
    }
  }

  @override
  Future<Either<Failure, SystemReportEntity>> getSystemReportById({
    required String reportId,
  }) async {
    try {
      Logger.info('Getting system report by ID: $reportId');
      final response = await _apiClient.get(
        ApiConfig.systemReportById(reportId),
      );

      if (response.statusCode == 200) {
        final responseData = response.data;
        final reportData =
            responseData['report'] ?? responseData['data'] ?? responseData;

        final model = SystemReportModel.fromJson(reportData);
        Logger.info('Successfully retrieved system report');
        return Right(model.toEntity());
      } else {
        final errorMessage =
            response.data['message'] ?? 'Failed to get system report';
        final errorCode = response.data['code'] ?? 'fetch_report_failed';
        Logger.warning('Failed to get system report: $errorMessage');
        return Left(Failure(message: errorMessage, code: errorCode));
      }
    } on DioException catch (e) {
      return _handleDioError(e);
    } catch (e) {
      Logger.error('Error in getSystemReportById: $e', error: e);
      debugPrint('Error in getSystemReportById: $e');
      return Left(Failure(message: 'Server error', code: 'server_error'));
    }
  }

  @override
  Future<Either<Failure, bool>> deleteSystemReport({
    required String reportId,
  }) async {
    try {
      Logger.info('Deleting system report by ID: $reportId');
      final response = await _apiClient.delete(
        ApiConfig.systemReportById(reportId),
      );

      if (response.statusCode == 200 || response.statusCode == 204) {
        Logger.info('Successfully deleted system report');
        return const Right(true);
      } else {
        final errorMessage =
            response.data['message'] ?? 'Failed to delete system report';
        final errorCode = response.data['code'] ?? 'delete_report_failed';
        Logger.warning('Failed to delete system report: $errorMessage');
        return Left(Failure(message: errorMessage, code: errorCode));
      }
    } on DioException catch (e) {
      return _handleDioError(e);
    } catch (e) {
      Logger.error('Error in deleteSystemReport: $e', error: e);
      debugPrint('Error in deleteSystemReport: $e');
      return Left(Failure(message: 'Server error', code: 'server_error'));
    }
  }

  @override
  Future<Either<Failure, SystemNotificationEntity>> createSystemNotification({
    required String userId,
    required String type,
    required String title,
    required String message,
    Map<String, dynamic>? data,
  }) async {
    try {
      Logger.info('Creating system notification: $title');
      final response = await _apiClient.post(
        ApiConfig.systemNotifications,
        data: {
          'user_id': userId,
          'type': type,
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

        final model = SystemNotificationModel.fromJson(notificationData);
        Logger.info('Successfully created system notification');
        return Right(model.toEntity());
      } else {
        final errorMessage =
            response.data['message'] ?? 'Failed to create system notification';
        final errorCode = response.data['code'] ?? 'create_notification_failed';
        Logger.warning('Failed to create system notification: $errorMessage');
        return Left(Failure(message: errorMessage, code: errorCode));
      }
    } on DioException catch (e) {
      return _handleDioError(e);
    } catch (e) {
      Logger.error('Error in createSystemNotification: $e', error: e);
      debugPrint('Error in createSystemNotification: $e');
      return Left(Failure(message: 'Server error', code: 'server_error'));
    }
  }

  @override
  Future<Either<Failure, List<SystemNotificationEntity>>>
      getSystemNotifications({
    int? limit,
    int? offset,
    String? type,
    bool? isRead,
  }) async {
    try {
      Logger.info('Getting system notifications: $type');
      final queryParams = <String, dynamic>{};
      if (limit != null) queryParams['limit'] = limit;
      if (offset != null) queryParams['offset'] = offset;
      if (type != null) queryParams['type'] = type;
      if (isRead != null) queryParams['is_read'] = isRead;

      final response = await _apiClient.get(
        ApiConfig.systemNotifications,
        queryParameters: queryParams,
      );

      if (response.statusCode == 200) {
        final responseData = response.data;
        final notificationsList =
            responseData['notifications'] ?? responseData['data'] ?? [];

        final models = (notificationsList as List)
            .map((json) => SystemNotificationModel.fromJson(json))
            .toList();
        Logger.info('Successfully retrieved system notifications');
        return right(models.map((model) => model.toEntity()).toList());
      } else {
        final errorMessage =
            response.data['message'] ?? 'Failed to get system notifications';
        final errorCode = response.data['code'] ?? 'fetch_notifications_failed';
        Logger.warning('Failed to get system notifications: $errorMessage');
        return Left(Failure(message: errorMessage, code: errorCode));
      }
    } on DioException catch (e) {
      return _handleDioError(e);
    } catch (e) {
      Logger.error('Error in getSystemNotifications: $e', error: e);
      debugPrint('Error in getSystemNotifications: $e');
      return Left(Failure(message: 'Server error', code: 'server_error'));
    }
  }

  @override
  Future<Either<Failure, SystemNotificationEntity>> markNotificationAsRead({
    required String notificationId,
  }) async {
    try {
      Logger.info('Marking system notification as read: $notificationId');
      final response = await _apiClient.put(
        ApiConfig.systemNotificationsMarkRead,
        data: {'notification_id': notificationId},
      );

      if (response.statusCode == 200) {
        final responseData = response.data;
        final notificationData = responseData['notification'] ??
            responseData['data'] ??
            responseData;

        final model = SystemNotificationModel.fromJson(notificationData);
        Logger.info('Successfully marked system notification as read');
        return Right(model.toEntity());
      } else {
        final errorMessage =
            response.data['message'] ?? 'Failed to mark notification as read';
        final errorCode = response.data['code'] ?? 'mark_read_failed';
        Logger.warning('Failed to mark notification as read: $errorMessage');
        return Left(Failure(message: errorMessage, code: errorCode));
      }
    } on DioException catch (e) {
      return _handleDioError(e);
    } catch (e) {
      Logger.error('Error in markNotificationAsRead: $e', error: e);
      debugPrint('Error in markNotificationAsRead: $e');
      return Left(Failure(message: 'Server error', code: 'server_error'));
    }
  }

  @override
  Future<Either<Failure, bool>> markAllNotificationsAsRead({
    required String userId,
  }) async {
    try {
      Logger.info('Marking all system notifications as read for user: $userId');
      final response = await _apiClient.put(
        ApiConfig.systemNotificationsMarkAllRead,
        data: {'user_id': userId},
      );

      if (response.statusCode == 200) {
        Logger.info('Successfully marked all system notifications as read');
        return const Right(true);
      } else {
        final errorMessage = response.data['message'] ??
            'Failed to mark all notifications as read';
        final errorCode = response.data['code'] ?? 'mark_all_read_failed';
        Logger.warning(
            'Failed to mark all notifications as read: $errorMessage');
        return Left(Failure(message: errorMessage, code: errorCode));
      }
    } on DioException catch (e) {
      return _handleDioError(e);
    } catch (e) {
      Logger.error('Error in markAllNotificationsAsRead: $e', error: e);
      debugPrint('Error in markAllNotificationsAsRead: $e');
      return Left(Failure(message: 'Server error', code: 'server_error'));
    }
  }

  @override
  Future<Either<Failure, bool>> deleteSystemNotification({
    required String notificationId,
  }) async {
    try {
      Logger.info('Deleting system notification by ID: $notificationId');
      final response = await _apiClient.delete(
        ApiConfig.systemNotificationById(notificationId),
      );

      if (response.statusCode == 200 || response.statusCode == 204) {
        Logger.info('Successfully deleted system notification');
        return const Right(true);
      } else {
        final errorMessage =
            response.data['message'] ?? 'Failed to delete system notification';
        final errorCode = response.data['code'] ?? 'delete_notification_failed';
        Logger.warning('Failed to delete system notification: $errorMessage');
        return Left(Failure(message: errorMessage, code: errorCode));
      }
    } on DioException catch (e) {
      return _handleDioError(e);
    } catch (e) {
      Logger.error('Error in deleteSystemNotification: $e', error: e);
      debugPrint('Error in deleteSystemNotification: $e');
      return Left(Failure(message: 'Server error', code: 'server_error'));
    }
  }

  @override
  Future<Either<Failure, SystemAuditLogEntity>> createAuditLog({
    required String userId,
    required String action,
    required String resourceType,
    required String resourceId,
    Map<String, dynamic>? oldValues,
    Map<String, dynamic>? newValues,
    required String ipAddress,
    required String userAgent,
    String? errorMessage,
    required String status,
  }) async {
    try {
      Logger.info('Creating audit log: $action');
      final response = await _apiClient.post(
        ApiConfig.systemAuditLogs,
        data: {
          'user_id': userId,
          'action': action,
          'resource_type': resourceType,
          'resource_id': resourceId,
          if (oldValues != null) 'old_values': oldValues,
          if (newValues != null) 'new_values': newValues,
          'ip_address': ipAddress,
          'user_agent': userAgent,
          if (errorMessage != null) 'error_message': errorMessage,
          'status': status,
        },
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
        final responseData = response.data;
        final auditLogData =
            responseData['audit_log'] ?? responseData['data'] ?? responseData;

        final model = SystemAuditLogModel.fromJson(auditLogData);
        Logger.info('Successfully created audit log');
        return Right(model.toEntity());
      } else {
        final errorMessage =
            response.data['message'] ?? 'Failed to create audit log';
        final errorCode = response.data['code'] ?? 'create_audit_log_failed';
        Logger.warning('Failed to create audit log: $errorMessage');
        return Left(Failure(message: errorMessage, code: errorCode));
      }
    } on DioException catch (e) {
      return _handleDioError(e);
    } catch (e) {
      Logger.error('Error in createAuditLog: $e', error: e);
      debugPrint('Error in createAuditLog: $e');
      return Left(Failure(message: 'Server error', code: 'server_error'));
    }
  }

  @override
  Future<Either<Failure, List<SystemAuditLogEntity>>> getAuditLogs({
    int? limit,
    int? offset,
    String? userId,
    String? action,
    String? resourceType,
    String? status,
    DateTime? startDate,
    DateTime? endDate,
  }) async {
    try {
      Logger.info('Getting audit logs: $userId');
      final queryParams = <String, dynamic>{};
      if (limit != null) queryParams['limit'] = limit;
      if (offset != null) queryParams['offset'] = offset;
      if (userId != null) queryParams['user_id'] = userId;
      if (action != null) queryParams['action'] = action;
      if (resourceType != null) queryParams['resource_type'] = resourceType;
      if (status != null) queryParams['status'] = status;
      if (startDate != null) {
        queryParams['start_date'] = startDate.toIso8601String();
      }
      if (endDate != null) {
        queryParams['end_date'] = endDate.toIso8601String();
      }

      final response = await _apiClient.get(
        ApiConfig.systemAuditLogs,
        queryParameters: queryParams,
      );

      if (response.statusCode == 200) {
        final responseData = response.data;
        final auditLogsList =
            responseData['audit_logs'] ?? responseData['data'] ?? [];

        final models = (auditLogsList as List)
            .map((json) => SystemAuditLogModel.fromJson(json))
            .toList();
        Logger.info('Successfully retrieved audit logs');
        return Right(models.map((model) => model.toEntity()).toList());
      } else {
        final errorMessage =
            response.data['message'] ?? 'Failed to get audit logs';
        final errorCode = response.data['code'] ?? 'fetch_audit_logs_failed';
        Logger.warning('Failed to get audit logs: $errorMessage');
        return Left(Failure(message: errorMessage, code: errorCode));
      }
    } on DioException catch (e) {
      return _handleDioError(e);
    } catch (e) {
      Logger.error('Error in getAuditLogs: $e', error: e);
      debugPrint('Error in getAuditLogs: $e');
      return Left(Failure(message: 'Server error', code: 'server_error'));
    }
  }

  @override
  Future<Either<Failure, SystemAuditLogEntity>> getAuditLogById({
    required String auditLogId,
  }) async {
    try {
      Logger.info('Getting audit log by ID: $auditLogId');
      final response = await _apiClient.get(
        ApiConfig.systemAuditLogById(auditLogId),
      );

      if (response.statusCode == 200) {
        final responseData = response.data;
        final auditLogData =
            responseData['audit_log'] ?? responseData['data'] ?? responseData;

        final model = SystemAuditLogModel.fromJson(auditLogData);
        Logger.info('Successfully retrieved audit log');
        return Right(model.toEntity());
      } else {
        final errorMessage =
            response.data['message'] ?? 'Failed to get audit log';
        final errorCode = response.data['code'] ?? 'fetch_audit_log_failed';
        Logger.warning('Failed to get audit log: $errorMessage');
        return Left(Failure(message: errorMessage, code: errorCode));
      }
    } on DioException catch (e) {
      return _handleDioError(e);
    } catch (e) {
      Logger.error('Error in getAuditLogById: $e', error: e);
      debugPrint('Error in getAuditLogById: $e');
      return Left(Failure(message: 'Server error', code: 'server_error'));
    }
  }

  @override
  Future<Either<Failure, List<UserEntity>>> getAllUsers({
    int? limit,
    int? offset,
    String? role,
    String? search,
  }) async {
    try {
      Logger.info('Getting all users: $role');
      final queryParams = <String, dynamic>{};
      if (limit != null) queryParams['limit'] = limit;
      if (offset != null) queryParams['offset'] = offset;
      if (role != null) queryParams['role'] = role;
      if (search != null && search.isNotEmpty) queryParams['search'] = search;

      final response = await _apiClient.get(
        ApiConfig.adminUsers,
        queryParameters: queryParams,
      );

      if (response.statusCode == 200) {
        final responseData = response.data;
        final usersList = responseData['users'] ?? responseData['data'] ?? [];

        final models = (usersList as List)
            .map((json) => UserModel.fromJson(json))
            .toList();
        Logger.info('Successfully retrieved all users');
        return Right(models.map((model) => model.toEntity()).toList());
      } else {
        final errorMessage =
            response.data['message'] ?? 'Failed to get all users';
        final errorCode = response.data['code'] ?? 'fetch_users_failed';
        Logger.warning('Failed to get all users: $errorMessage');
        return Left(Failure(message: errorMessage, code: errorCode));
      }
    } on DioException catch (e) {
      return _handleDioError(e);
    } catch (e) {
      Logger.error('Error in getAllUsers: $e', error: e);
      debugPrint('Error in getAllUsers: $e');
      return Left(Failure(message: 'Server error', code: 'server_error'));
    }
  }

  @override
  Future<Either<Failure, UserEntity>> getUserById({
    required String userId,
  }) async {
    try {
      Logger.info('Getting user by ID: $userId');
      final response = await _apiClient.get(
        ApiConfig.adminUserById(userId),
      );

      if (response.statusCode == 200) {
        final responseData = response.data;
        final userData =
            responseData['user'] ?? responseData['data'] ?? responseData;

        final model = UserModel.fromJson(userData);
        Logger.info('Successfully retrieved user');
        return Right(model.toEntity());
      } else {
        final errorMessage = response.data['message'] ?? 'Failed to get user';
        final errorCode = response.data['code'] ?? 'fetch_user_failed';
        Logger.warning('Failed to get user: $errorMessage');
        return Left(Failure(message: errorMessage, code: errorCode));
      }
    } on DioException catch (e) {
      return _handleDioError(e);
    } catch (e) {
      Logger.error('Error in getUserById: $e', error: e);
      debugPrint('Error in getUserById: $e');
      return Left(Failure(message: 'Server error', code: 'server_error'));
    }
  }

  @override
  Future<Either<Failure, UserEntity>> updateUserRole({
    required String userId,
    required String role,
  }) async {
    try {
      Logger.info('Updating user role: $userId to $role');
      final response = await _apiClient.put(
        ApiConfig.adminUsersUpdateRole,
        data: {
          'user_id': userId,
          'role': role,
        },
      );

      if (response.statusCode == 200) {
        final responseData = response.data;
        final userData =
            responseData['user'] ?? responseData['data'] ?? responseData;

        final model = UserModel.fromJson(userData);
        Logger.info('Successfully updated user role');
        return Right(model.toEntity());
      } else {
        final errorMessage =
            response.data['message'] ?? 'Failed to update user role';
        final errorCode = response.data['code'] ?? 'update_user_role_failed';
        Logger.warning('Failed to update user role: $errorMessage');
        return Left(Failure(message: errorMessage, code: errorCode));
      }
    } on DioException catch (e) {
      return _handleDioError(e);
    } catch (e) {
      Logger.error('Error in updateUserRole: $e', error: e);
      debugPrint('Error in updateUserRole: $e');
      return Left(Failure(message: 'Server error', code: 'server_error'));
    }
  }

  @override
  Future<Either<Failure, bool>> deactivateUser({
    required String userId,
  }) async {
    try {
      Logger.info('Deactivating user: $userId');
      final response = await _apiClient.put(
        ApiConfig.adminUsersDeactivate,
        data: {'user_id': userId},
      );

      if (response.statusCode == 200) {
        Logger.info('Successfully deactivated user');
        return const Right(true);
      } else {
        final errorMessage =
            response.data['message'] ?? 'Failed to deactivate user';
        final errorCode = response.data['code'] ?? 'deactivate_user_failed';
        Logger.warning('Failed to deactivate user: $errorMessage');
        return Left(Failure(message: errorMessage, code: errorCode));
      }
    } on DioException catch (e) {
      return _handleDioError(e);
    } catch (e) {
      Logger.error('Error in deactivateUser: $e', error: e);
      debugPrint('Error in deactivateUser: $e');
      return Left(Failure(message: 'Server error', code: 'server_error'));
    }
  }

  @override
  Future<Either<Failure, bool>> activateUser({
    required String userId,
  }) async {
    try {
      Logger.info('Activating user: $userId');
      final response = await _apiClient.put(
        ApiConfig.adminUsersActivate,
        data: {'user_id': userId},
      );

      if (response.statusCode == 200) {
        Logger.info('Successfully activated user');
        return const Right(true);
      } else {
        final errorMessage =
            response.data['message'] ?? 'Failed to activate user';
        final errorCode = response.data['code'] ?? 'activate_user_failed';
        Logger.warning('Failed to activate user: $errorMessage');
        return Left(Failure(message: errorMessage, code: errorCode));
      }
    } on DioException catch (e) {
      return _handleDioError(e);
    } catch (e) {
      Logger.error('Error in activateUser: $e', error: e);
      debugPrint('Error in activateUser: $e');
      return Left(Failure(message: 'Server error', code: 'server_error'));
    }
  }

  @override
  Future<Either<Failure, bool>> deleteUser({
    required String userId,
  }) async {
    try {
      Logger.info('Deleting user: $userId');
      final response = await _apiClient.delete(
        ApiConfig.adminUserById(userId),
      );

      if (response.statusCode == 200 || response.statusCode == 204) {
        Logger.info('Successfully deleted user');
        return const Right(true);
      } else {
        final errorMessage =
            response.data['message'] ?? 'Failed to delete user';
        final errorCode = response.data['code'] ?? 'delete_user_failed';
        Logger.warning('Failed to delete user: $errorMessage');
        return Left(Failure(message: errorMessage, code: errorCode));
      }
    } on DioException catch (e) {
      return _handleDioError(e);
    } catch (e) {
      Logger.error('Error in deleteUser: $e', error: e);
      debugPrint('Error in deleteUser: $e');
      return Left(Failure(message: 'Server error', code: 'server_error'));
    }
  }

  @override
  Future<Either<Failure, Map<String, dynamic>>> getSystemStatistics() async {
    try {
      Logger.info('Getting system statistics');
      final response = await _apiClient.get(ApiConfig.systemStatistics);

      if (response.statusCode == 200) {
        final responseData = response.data;
        final statistics =
            responseData['statistics'] ?? responseData['data'] ?? responseData;

        Logger.info('Successfully retrieved system statistics');
        return Right(Map<String, dynamic>.from(statistics));
      } else {
        final errorMessage =
            response.data['message'] ?? 'Failed to get system statistics';
        final errorCode = response.data['code'] ?? 'fetch_statistics_failed';
        Logger.warning('Failed to get system statistics: $errorMessage');
        return Left(Failure(message: errorMessage, code: errorCode));
      }
    } on DioException catch (e) {
      return _handleDioError(e);
    } catch (e) {
      Logger.error('Error in getSystemStatistics: $e', error: e);
      debugPrint('Error in getSystemStatistics: $e');
      return Left(Failure(message: 'Server error', code: 'server_error'));
    }
  }

  @override
  Future<Either<Failure, Map<String, dynamic>>> getSystemStatisticsByDateRange({
    required DateTime startDate,
    required DateTime endDate,
  }) async {
    try {
      Logger.info(
          'Getting system statistics by date range: $startDate to $endDate');
      final startDateStr = startDate.toIso8601String().split('T')[0];
      final endDateStr = endDate.toIso8601String().split('T')[0];
      final response = await _apiClient.get(
        ApiConfig.systemStatisticsByDateRange,
        queryParameters: {
          'start_date': startDateStr,
          'end_date': endDateStr,
        },
      );

      if (response.statusCode == 200) {
        final responseData = response.data;
        final statistics =
            responseData['statistics'] ?? responseData['data'] ?? responseData;

        Logger.info('Successfully retrieved system statistics by date range');
        return Right(Map<String, dynamic>.from(statistics));
      } else {
        final errorMessage = response.data['message'] ??
            'Failed to get system statistics by date range';
        final errorCode = response.data['code'] ?? 'fetch_statistics_failed';
        Logger.warning('Failed to get system statistics: $errorMessage');
        return Left(Failure(message: errorMessage, code: errorCode));
      }
    } on DioException catch (e) {
      return _handleDioError(e);
    } catch (e) {
      Logger.error('Error in getSystemStatisticsByDateRange: $e', error: e);
      debugPrint('Error in getSystemStatisticsByDateRange: $e');
      return Left(Failure(message: 'Server error', code: 'server_error'));
    }
  }

  @override
  Future<Either<Failure, Map<String, dynamic>>> exportSystemData({
    required String format,
    required DateTime startDate,
    required DateTime endDate,
    List<String>? dataTypes,
  }) async {
    try {
      Logger.info('Exporting system data: $format');
      final startDateStr = startDate.toIso8601String().split('T')[0];
      final endDateStr = endDate.toIso8601String().split('T')[0];
      final response = await _apiClient.post(
        ApiConfig.systemDataExport,
        data: {
          'format': format,
          'start_date': startDateStr,
          'end_date': endDateStr,
          if (dataTypes != null) 'data_types': dataTypes,
        },
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
        final responseData = response.data;
        final exportData =
            responseData['export'] ?? responseData['data'] ?? responseData;

        Logger.info('Successfully exported system data');
        return Right(Map<String, dynamic>.from(exportData));
      } else {
        final errorMessage =
            response.data['message'] ?? 'Failed to export system data';
        final errorCode = response.data['code'] ?? 'export_data_failed';
        Logger.warning('Failed to export system data: $errorMessage');
        return Left(Failure(message: errorMessage, code: errorCode));
      }
    } on DioException catch (e) {
      return _handleDioError(e);
    } catch (e) {
      Logger.error('Error in exportSystemData: $e', error: e);
      debugPrint('Error in exportSystemData: $e');
      return Left(Failure(message: 'Server error', code: 'server_error'));
    }
  }

  @override
  Future<Either<Failure, Map<String, dynamic>>> getSystemHealth() async {
    try {
      Logger.info('Getting system health');
      final response = await _apiClient.get(ApiConfig.systemHealth);

      if (response.statusCode == 200) {
        final responseData = response.data;
        final healthData =
            responseData['health'] ?? responseData['data'] ?? responseData;

        Logger.info('Successfully retrieved system health');
        return Right(Map<String, dynamic>.from(healthData));
      } else {
        final errorMessage =
            response.data['message'] ?? 'Failed to get system health';
        final errorCode = response.data['code'] ?? 'fetch_health_failed';
        Logger.warning('Failed to get system health: $errorMessage');
        return Left(Failure(message: errorMessage, code: errorCode));
      }
    } on DioException catch (e) {
      return _handleDioError(e);
    } catch (e) {
      Logger.error('Error in getSystemHealth: $e', error: e);
      debugPrint('Error in getSystemHealth: $e');
      return Left(Failure(message: 'Server error', code: 'server_error'));
    }
  }

  @override
  Future<Either<Failure, bool>> performSystemMaintenance({
    required String maintenanceType,
  }) async {
    try {
      Logger.info('Performing system maintenance: $maintenanceType');
      final response = await _apiClient.post(
        ApiConfig.systemMaintenance,
        data: {'maintenance_type': maintenanceType},
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
        Logger.info('Successfully performed system maintenance');
        return const Right(true);
      } else {
        final errorMessage =
            response.data['message'] ?? 'Failed to perform system maintenance';
        final errorCode = response.data['code'] ?? 'maintenance_failed';
        Logger.warning('Failed to perform system maintenance: $errorMessage');
        return Left(Failure(message: errorMessage, code: errorCode));
      }
    } on DioException catch (e) {
      return _handleDioError(e);
    } catch (e) {
      Logger.error('Error in performSystemMaintenance: $e', error: e);
      debugPrint('Error in performSystemMaintenance: $e');
      return Left(Failure(message: 'Server error', code: 'server_error'));
    }
  }

  @override
  Stream<SystemDashboardEntity> getSystemDashboardStream() {
    Logger.info('Getting system dashboard stream');
    // Simplified implementation - return a periodic stream
    return Stream.periodic(const Duration(seconds: 30), (_) {
      Logger.info('Successfully retrieved system dashboard stream');
      return SystemDashboardModel.fromJson({
        'total_users': 0,
        'total_teachers': 0,
        'total_students': 0,
        'total_classes': 0,
        'total_subjects': 0,
        'total_schedules': 0,
        'total_attendance_records': 0,
        'total_augmentation_sessions': 0,
        'average_attendance_rate': 0.0,
        'system_uptime': 99.9,
        'storage_usage': 0.0,
        'total_storage_size': 0,
        'used_storage_size': 0,
        'recent_activity': <String, dynamic>{},
        'performance_metrics': {},
        'error_metrics': {},
        'user_activity_metrics': {},
        'top_performing_classes': <Map<String, dynamic>>[],
        'top_performing_teachers': <Map<String, dynamic>>[],
        'recent_notifications': <Map<String, dynamic>>[],
        'system_alerts': <Map<String, dynamic>>[],
      }).toEntity();
    });
  }

  @override
  Stream<List<SystemNotificationEntity>> getSystemNotificationsStream() {
    Logger.info('Getting system notifications stream');
    // Simplified implementation - return empty stream
    Logger.info('Successfully retrieved system notifications stream');
    return Stream.value(<SystemNotificationEntity>[]);
  }

  @override
  Stream<SystemAnalyticsEntity> getSystemAnalyticsStream() {
    Logger.info('Getting system analytics stream');
    // Simplified implementation - return empty stream
    Logger.info('Successfully retrieved system analytics stream');
    return Stream.value(SystemAnalyticsModel.fromJson({
      'id': 'stream',
      'date': DateTime.now().toIso8601String().split('T')[0],
      'total_users': 0,
      'total_teachers': 0,
      'total_students': 0,
      'total_classes': 0,
      'total_subjects': 0,
      'total_schedules': 0,
      'total_attendance_records': 0,
      'total_augmentation_sessions': 0,
      'average_attendance_rate': 0.0,
      'system_uptime': 99.9,
      'storage_usage': 0.0,
      'total_storage_size': 0,
      'used_storage_size': 0,
      'performance_metrics': {},
      'error_metrics': {},
      'user_activity_metrics': {},
      'created_at': DateTime.now().toIso8601String(),
      'updated_at': DateTime.now().toIso8601String(),
    }).toEntity());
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
          return Left(Failure(
            message: errorMessage,
            code: errorCode,
            details: responseData['details'],
          ));
        case 401:
          return Left(Failure(
            message: errorMessage,
            code: 'unauthorized',
            details: 'Invalid credentials or token expired',
          ));
        case 403:
          return Left(Failure(
            message: errorMessage,
            code: 'forbidden',
            details: 'Access denied',
          ));
        case 404:
          return Left(Failure(
            message: errorMessage,
            code: errorCode,
            details: 'Resource not found',
          ));
        case 409:
          return Left(Failure(
            message: errorMessage,
            code: errorCode,
            details: responseData['details'],
          ));
        case 422:
          return Left(Failure(
            message: errorMessage,
            code: 'validation_error',
            details: responseData['errors'] ?? responseData['details'],
          ));
        case 500:
        case 502:
        case 503:
          return Left(Failure(
            message: errorMessage,
            code: 'server_error',
            details: 'Internal server error',
          ));
        default:
          return Left(Failure(
            message: errorMessage,
            code: errorCode,
          ));
      }
    } else if (error.type == DioExceptionType.connectionTimeout ||
        error.type == DioExceptionType.receiveTimeout ||
        error.type == DioExceptionType.sendTimeout) {
      return Left(Failure(
        message: 'Connection timeout. Please check your internet connection.',
        code: 'timeout',
      ));
    } else if (error.type == DioExceptionType.connectionError) {
      return Left(Failure(
        message: 'No internet connection. Please check your network.',
        code: 'network_error',
      ));
    } else {
      return Left(Failure(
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
