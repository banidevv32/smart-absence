import 'package:dartz/dartz.dart';
import '../../core/utils/failures.dart';
import '../entities/system_analytics_entity.dart';
import '../entities/system_report_entity.dart';
import '../entities/system_notification_entity.dart';
import '../entities/system_audit_log_entity.dart';
import '../entities/system_dashboard_entity.dart';
import '../entities/user_entity.dart';

abstract class ISuperAdminRepository {
  // System Analytics
  Future<Either<Failure, SystemAnalyticsEntity>> getSystemAnalytics({
    required DateTime date,
  });

  Future<Either<Failure, List<SystemAnalyticsEntity>>>
      getSystemAnalyticsByDateRange({
    required DateTime startDate,
    required DateTime endDate,
  });

  Future<Either<Failure, SystemAnalyticsEntity>> calculateSystemAnalytics({
    required DateTime date,
  });

  // System Dashboard
  Future<Either<Failure, SystemDashboardEntity>> getSystemDashboard();

  Future<Either<Failure, SystemDashboardEntity>> getSystemDashboardByDateRange({
    required DateTime startDate,
    required DateTime endDate,
  });

  // System Reports
  Future<Either<Failure, SystemReportEntity>> generateSystemReport({
    required String title,
    required String description,
    required String reportType,
    required Map<String, dynamic> filters,
  });

  Future<Either<Failure, List<SystemReportEntity>>> getSystemReports({
    int? limit,
    int? offset,
    String? reportType,
  });

  Future<Either<Failure, SystemReportEntity>> getSystemReportById({
    required String reportId,
  });

  Future<Either<Failure, bool>> deleteSystemReport({
    required String reportId,
  });

  // System Notifications
  Future<Either<Failure, SystemNotificationEntity>> createSystemNotification({
    required String userId,
    required String type,
    required String title,
    required String message,
    Map<String, dynamic>? data,
  });

  Future<Either<Failure, List<SystemNotificationEntity>>>
      getSystemNotifications({
    int? limit,
    int? offset,
    String? type,
    bool? isRead,
  });

  Future<Either<Failure, SystemNotificationEntity>> markNotificationAsRead({
    required String notificationId,
  });

  Future<Either<Failure, bool>> markAllNotificationsAsRead({
    required String userId,
  });

  Future<Either<Failure, bool>> deleteSystemNotification({
    required String notificationId,
  });

  // System Audit Logs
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
  });

  Future<Either<Failure, List<SystemAuditLogEntity>>> getAuditLogs({
    int? limit,
    int? offset,
    String? userId,
    String? action,
    String? resourceType,
    String? status,
    DateTime? startDate,
    DateTime? endDate,
  });

  Future<Either<Failure, SystemAuditLogEntity>> getAuditLogById({
    required String auditLogId,
  });

  // User Management
  Future<Either<Failure, List<UserEntity>>> getAllUsers({
    int? limit,
    int? offset,
    String? role,
    String? search,
  });

  Future<Either<Failure, UserEntity>> getUserById({
    required String userId,
  });

  Future<Either<Failure, UserEntity>> updateUserRole({
    required String userId,
    required String role,
  });

  Future<Either<Failure, bool>> deactivateUser({
    required String userId,
  });

  Future<Either<Failure, bool>> activateUser({
    required String userId,
  });

  Future<Either<Failure, bool>> deleteUser({
    required String userId,
  });

  // System Statistics
  Future<Either<Failure, Map<String, dynamic>>> getSystemStatistics();

  Future<Either<Failure, Map<String, dynamic>>> getSystemStatisticsByDateRange({
    required DateTime startDate,
    required DateTime endDate,
  });

  // Data Export
  Future<Either<Failure, Map<String, dynamic>>> exportSystemData({
    required String format,
    required DateTime startDate,
    required DateTime endDate,
    List<String>? dataTypes,
  });

  // System Health
  Future<Either<Failure, Map<String, dynamic>>> getSystemHealth();

  Future<Either<Failure, bool>> performSystemMaintenance({
    required String maintenanceType,
  });

  // Real-time Updates
  Stream<SystemDashboardEntity> getSystemDashboardStream();

  Stream<List<SystemNotificationEntity>> getSystemNotificationsStream();

  Stream<SystemAnalyticsEntity> getSystemAnalyticsStream();
}
