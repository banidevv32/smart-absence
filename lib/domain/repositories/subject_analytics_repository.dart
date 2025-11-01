import 'package:dartz/dartz.dart';
import '../entities/subject_analytics_entity.dart';
import '../entities/subject_report_entity.dart';
import '../entities/subject_utilization_entity.dart';
import '../failures/failure.dart';

abstract class ISubjectAnalyticsRepository {
  // Analytics Operations
  Future<Either<Failure, SubjectAnalyticsEntity>> calculateSubjectAnalytics({
    required String subjectId,
    required String classId,
    required String teacherId,
    required DateTime date,
  });

  Future<Either<Failure, List<SubjectAnalyticsEntity>>>
      getSubjectAnalyticsByDateRange({
    required String subjectId,
    required DateTime startDate,
    required DateTime endDate,
    int? limit,
    int? offset,
  });

  Future<Either<Failure, List<SubjectAnalyticsEntity>>>
      getSubjectAnalyticsByClass({
    required String classId,
    required DateTime startDate,
    required DateTime endDate,
    int? limit,
    int? offset,
  });

  Future<Either<Failure, List<SubjectAnalyticsEntity>>>
      getSubjectAnalyticsByTeacher({
    required String teacherId,
    required DateTime startDate,
    required DateTime endDate,
    int? limit,
    int? offset,
  });

  Future<Either<Failure, Map<String, dynamic>>> getSubjectDashboardStats({
    required String subjectId,
    DateTime? startDate,
    DateTime? endDate,
  });

  Future<Either<Failure, Map<String, dynamic>>> getSubjectPerformanceMetrics({
    required String subjectId,
    DateTime? startDate,
    DateTime? endDate,
  });

  // Report Operations
  Future<Either<Failure, SubjectReportEntity>> generateSubjectReport({
    required String title,
    required String description,
    required String reportType,
    required String generatedBy,
    required Map<String, dynamic> filters,
  });

  Future<Either<Failure, List<SubjectReportEntity>>> getSubjectReportsByUser({
    required String userId,
    String? reportType,
    DateTime? startDate,
    DateTime? endDate,
    int? limit,
    int? offset,
  });

  Future<Either<Failure, SubjectReportEntity>> getSubjectReportById(
      String reportId);

  Future<Either<Failure, Unit>> deleteSubjectReport(String reportId);

  // Utilization Operations
  Future<Either<Failure, SubjectUtilizationEntity>>
      calculateSubjectUtilization({
    required String subjectId,
    required String classId,
    required String dayOfWeek,
    required String timeSlot,
    required DateTime date,
  });

  Future<Either<Failure, List<SubjectUtilizationEntity>>>
      getSubjectUtilizationByDateRange({
    required String subjectId,
    required DateTime startDate,
    required DateTime endDate,
    int? limit,
    int? offset,
  });

  Future<Either<Failure, List<SubjectUtilizationEntity>>>
      getSubjectUtilizationByClass({
    required String classId,
    required DateTime startDate,
    required DateTime endDate,
    int? limit,
    int? offset,
  });

  Future<Either<Failure, Map<String, dynamic>>> getSubjectUtilizationStats({
    required String subjectId,
    DateTime? startDate,
    DateTime? endDate,
  });

  // Batch Processing
  Future<Either<Failure, List<SubjectAnalyticsEntity>>>
      processBatchSubjectAnalytics({
    required List<String> subjectIds,
    required List<String> classIds,
    required DateTime startDate,
    required DateTime endDate,
  });

  Future<Either<Failure, Map<String, dynamic>>> exportSubjectAnalyticsData({
    required String subjectId,
    required String format, // 'json', 'csv', 'excel'
    DateTime? startDate,
    DateTime? endDate,
  });

  // Real-time Updates
  Future<Either<Failure, Unit>> startRealTimeSubjectAnalyticsUpdates();

  Future<Either<Failure, Unit>> stopRealTimeSubjectAnalyticsUpdates();
}
