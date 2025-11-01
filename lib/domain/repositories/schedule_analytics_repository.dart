import 'package:dartz/dartz.dart';
import '../entities/schedule_analytics_entity.dart';
import '../entities/schedule_report_entity.dart';
import '../entities/schedule_utilization_entity.dart';
import '../failures/failure.dart';

abstract class IScheduleAnalyticsRepository {
  // Schedule Analytics
  Future<Either<Failure, List<ScheduleAnalyticsEntity>>> getAnalyticsByUser({
    required String userId,
    String? subjectId,
    String? classId,
    DateTime? startDate,
    DateTime? endDate,
  });

  Future<Either<Failure, List<ScheduleAnalyticsEntity>>> getAnalyticsByClass({
    required String classId,
    String? subjectId,
    DateTime? startDate,
    DateTime? endDate,
  });

  Future<Either<Failure, List<ScheduleAnalyticsEntity>>> getAnalyticsBySubject({
    required String subjectId,
    String? classId,
    DateTime? startDate,
    DateTime? endDate,
  });

  Future<Either<Failure, ScheduleAnalyticsEntity>> getAnalyticsById(
      String analyticsId);

  Future<Either<Failure, ScheduleAnalyticsEntity>> calculateAnalytics({
    required String userId,
    required String subjectId,
    required String classId,
    required DateTime date,
  });

  Future<Either<Failure, Unit>> deleteAnalytics(String analyticsId);

  // Schedule Reports
  Future<Either<Failure, List<ScheduleReportEntity>>> getReportsByUser({
    required String userId,
    String? reportType,
    int? limit,
    int? offset,
  });

  Future<Either<Failure, ScheduleReportEntity>> getReportById(String reportId);

  Future<Either<Failure, ScheduleReportEntity>> generateReport({
    required String title,
    required String description,
    required String reportType,
    required String generatedBy,
    required Map<String, dynamic> filters,
  });

  Future<Either<Failure, ScheduleReportEntity>> updateReport({
    required String reportId,
    String? title,
    String? description,
    Map<String, dynamic>? data,
    String? filePath,
    bool? isPublic,
    DateTime? expiresAt,
  });

  Future<Either<Failure, Unit>> deleteReport(String reportId);

  // Schedule Utilization
  Future<Either<Failure, List<ScheduleUtilizationEntity>>>
      getUtilizationByRoom({
    required String roomId,
    String? dayOfWeek,
    DateTime? startDate,
    DateTime? endDate,
  });

  Future<Either<Failure, List<ScheduleUtilizationEntity>>> getUtilizationByDay({
    required String dayOfWeek,
    DateTime? date,
  });

  Future<Either<Failure, List<ScheduleUtilizationEntity>>>
      getUtilizationByTimeSlot({
    required String timeSlot,
    DateTime? date,
  });

  Future<Either<Failure, ScheduleUtilizationEntity>> calculateUtilization({
    required String roomId,
    required String dayOfWeek,
    required String timeSlot,
    required DateTime date,
  });

  // Dashboard Analytics
  Future<Either<Failure, Map<String, dynamic>>> getDashboardStats({
    required String userId,
    DateTime? startDate,
    DateTime? endDate,
  });

  Future<Either<Failure, Map<String, dynamic>>> getClassPerformance({
    required String classId,
    DateTime? startDate,
    DateTime? endDate,
  });

  Future<Either<Failure, Map<String, dynamic>>> getTeacherWorkload({
    required String teacherId,
    DateTime? startDate,
    DateTime? endDate,
  });

  Future<Either<Failure, Map<String, dynamic>>> getRoomEfficiency({
    DateTime? startDate,
    DateTime? endDate,
  });
}
