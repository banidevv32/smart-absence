import 'package:dartz/dartz.dart';
import 'package:smart_absence/domain/entities/main_dashboard_entity.dart';
import 'package:smart_absence/domain/failures/failure.dart';

abstract class IMainDashboardRepository {
  /// Get main dashboard data for a user
  Future<Either<Failure, MainDashboardEntity>> getMainDashboard(String userId);

  /// Get main dashboard data with date range
  Future<Either<Failure, MainDashboardEntity>> getMainDashboardByDateRange(
    String userId,
    DateTime startDate,
    DateTime endDate,
  );

  /// Get recent activities for a user
  Future<Either<Failure, List<RecentActivityEntity>>> getRecentActivities(
    String userId, {
    int limit = 10,
  });

  /// Get quick stats for a user
  Future<Either<Failure, List<QuickStatsEntity>>> getQuickStats(String userId);

  /// Get upcoming schedules for a user
  Future<Either<Failure, List<UpcomingScheduleEntity>>> getUpcomingSchedules(
    String userId, {
    int limit = 5,
  });

  /// Get monthly statistics for a user
  Future<Either<Failure, Map<String, dynamic>>> getMonthlyStats(
    String userId,
    int year,
    int month,
  );

  /// Get weekly statistics for a user
  Future<Either<Failure, Map<String, dynamic>>> getWeeklyStats(
    String userId,
    DateTime weekStart,
  );

  /// Get today's attendance status
  Future<Either<Failure, Map<String, dynamic>>> getTodayAttendanceStatus(
    String userId,
  );

  /// Stream main dashboard updates
  Stream<Either<Failure, MainDashboardEntity>> getMainDashboardStream(
    String userId,
  );

  /// Refresh dashboard data
  Future<Either<Failure, MainDashboardEntity>> refreshDashboard(String userId);

  /// Get dashboard analytics
  Future<Either<Failure, Map<String, dynamic>>> getDashboardAnalytics(
    String userId, {
    String period = 'monthly',
  });
}
