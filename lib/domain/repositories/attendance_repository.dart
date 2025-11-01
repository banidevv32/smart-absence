import 'package:dartz/dartz.dart';
import '../entities/attendance_entity.dart';
import '../entities/attendance_analytics_entity.dart';
import '../entities/attendance_report_entity.dart';
import '../entities/attendance_notification_entity.dart';
import '../failures/failure.dart';

abstract class IAttendanceRepository {
  // Basic attendance operations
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
  });

  Future<Either<Failure, AttendanceEntity>> updateAttendance({
    required String attendanceId,
    DateTime? checkOutTime,
    String? status,
    String? notes,
  });

  Future<Either<Failure, AttendanceEntity>> getAttendanceById(
      String attendanceId);

  Future<Either<Failure, List<AttendanceEntity>>> getAttendanceByUser({
    required String userId,
    DateTime? startDate,
    DateTime? endDate,
  });

  Future<Either<Failure, List<AttendanceEntity>>> getAttendanceBySubject({
    required String subjectId,
    DateTime? startDate,
    DateTime? endDate,
  });

  Future<Either<Failure, List<AttendanceEntity>>> getAttendanceBySchedule({
    required String scheduleId,
    DateTime? date,
  });

  Future<Either<Failure, List<AttendanceEntity>>> getTodayAttendance({
    required String userId,
  });

  Future<Either<Failure, bool>> checkAttendanceExists({
    required String userId,
    required String scheduleId,
    required DateTime date,
  });

  // Analytics operations
  Future<Either<Failure, AttendanceAnalyticsEntity>> calculateUserAnalytics({
    required String userId,
    required String subjectId,
    required String classId,
    required DateTime date,
  });

  Future<Either<Failure, List<AttendanceAnalyticsEntity>>> getUserAnalytics({
    required String userId,
    DateTime? startDate,
    DateTime? endDate,
  });

  Future<Either<Failure, List<AttendanceAnalyticsEntity>>> getClassAnalytics({
    required String classId,
    required String subjectId,
    DateTime? startDate,
    DateTime? endDate,
  });

  // Report operations
  Future<Either<Failure, AttendanceReportEntity>> generateReport({
    required AttendanceReportType reportType,
    required Map<String, dynamic> filters,
    required String generatedBy,
  });

  Future<Either<Failure, List<AttendanceReportEntity>>> getUserReports({
    required String userId,
    AttendanceReportType? reportType,
    int? limit,
    int? offset,
  });

  Future<Either<Failure, AttendanceReportEntity>> getReportById(
      String reportId);

  Future<Either<Failure, bool>> deleteReport(String reportId);

  // Notification operations
  Future<Either<Failure, AttendanceNotificationEntity>> createNotification({
    required String userId,
    required AttendanceNotificationType type,
    required String title,
    required String message,
    Map<String, dynamic>? data,
  });

  Future<Either<Failure, List<AttendanceNotificationEntity>>>
      getUserNotifications({
    required String userId,
    bool? isRead,
    int? limit,
    int? offset,
  });

  Future<Either<Failure, bool>> markNotificationAsRead(String notificationId);

  Future<Either<Failure, bool>> markAllNotificationsAsRead(String userId);

  Future<Either<Failure, int>> getUnreadNotificationCount(String userId);
}
