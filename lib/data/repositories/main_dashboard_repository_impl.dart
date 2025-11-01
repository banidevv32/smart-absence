import 'dart:async';
import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:smart_absence/core/config/api_config.dart';
import 'package:smart_absence/core/network/api_client.dart';
import 'package:smart_absence/core/utils/logger.dart';
import 'package:smart_absence/domain/entities/main_dashboard_entity.dart';
import 'package:smart_absence/domain/failures/failure.dart';
import 'package:smart_absence/domain/repositories/main_dashboard_repository.dart';
import 'package:smart_absence/data/models/main_dashboard_model.dart';

class MainDashboardRepositoryImpl implements IMainDashboardRepository {
  final ApiClient _apiClient;

  MainDashboardRepositoryImpl(this._apiClient);

  @override
  Future<Either<Failure, MainDashboardEntity>> getMainDashboard(
      String userId) async {
    try {
      Logger.info('Getting main dashboard for user: $userId');

      final response = await _apiClient.get(
        ApiConfig.dashboardMain,
        queryParameters: {'user_id': userId},
      );

      if (response.statusCode == 200) {
        final responseData = response.data;

        // Handle both 'dashboard' and 'data' response formats
        final dashboardData =
            responseData['dashboard'] ?? responseData['data'] ?? responseData;

        final dashboard = MainDashboardModel.fromJson(dashboardData);
        Logger.info('Successfully fetched main dashboard data');
        return right(dashboard);
      } else {
        final errorMessage =
            response.data['message'] ?? 'Failed to get dashboard data';
        final errorCode = response.data['code'] ?? 'dashboard_fetch_failed';
        Logger.warning('Failed to get dashboard: $errorMessage');
        return left(Failure(message: errorMessage, code: errorCode));
      }
    } on DioException catch (e) {
      return _handleDioError(e);
    } catch (e) {
      Logger.error('Error getting main dashboard: $e', error: e);
      debugPrint('Error getting main dashboard: $e');
      return left(Failure(
        message: 'Failed to get dashboard data',
        code: 'server_error',
      ));
    }
  }

  @override
  Future<Either<Failure, MainDashboardEntity>> getMainDashboardByDateRange(
    String userId,
    DateTime startDate,
    DateTime endDate,
  ) async {
    try {
      Logger.info(
          'Getting main dashboard for user: $userId, date range: $startDate to $endDate');

      final response = await _apiClient.get(
        ApiConfig.dashboardMain,
        queryParameters: {
          'user_id': userId,
          'start_date': startDate.toIso8601String(),
          'end_date': endDate.toIso8601String(),
        },
      );

      if (response.statusCode == 200) {
        final responseData = response.data;
        final dashboardData =
            responseData['dashboard'] ?? responseData['data'] ?? responseData;

        final dashboard = MainDashboardModel.fromJson(dashboardData);
        Logger.info('Successfully fetched main dashboard data for date range');
        return right(dashboard);
      } else {
        final errorMessage =
            response.data['message'] ?? 'Failed to get dashboard data';
        final errorCode = response.data['code'] ?? 'dashboard_fetch_failed';
        Logger.warning('Failed to get dashboard: $errorMessage');
        return left(Failure(message: errorMessage, code: errorCode));
      }
    } on DioException catch (e) {
      return _handleDioError(e);
    } catch (e) {
      Logger.error('Error getting main dashboard by date range: $e', error: e);
      debugPrint('Error getting main dashboard by date range: $e');
      return left(Failure(
        message: 'Failed to get dashboard data for date range',
        code: 'server_error',
      ));
    }
  }

  @override
  Future<Either<Failure, List<RecentActivityEntity>>> getRecentActivities(
    String userId, {
    int limit = 10,
  }) async {
    try {
      Logger.info('Getting recent activities for user: $userId, limit: $limit');

      final response = await _apiClient.get(
        ApiConfig.dashboardRecentActivities,
        queryParameters: {
          'user_id': userId,
          'limit': limit.toString(),
        },
      );

      if (response.statusCode == 200) {
        final responseData = response.data;
        final activitiesData =
            responseData['activities'] ?? responseData['data'] ?? [];

        final activities = (activitiesData as List<dynamic>)
            .map((e) => RecentActivityModel.fromJson(e as Map<String, dynamic>))
            .toList();

        Logger.info(
            'Successfully fetched ${activities.length} recent activities');
        return right(activities);
      } else {
        final errorMessage =
            response.data['message'] ?? 'Failed to get recent activities';
        final errorCode = response.data['code'] ?? 'activities_fetch_failed';
        Logger.warning('Failed to get recent activities: $errorMessage');
        return left(Failure(message: errorMessage, code: errorCode));
      }
    } on DioException catch (e) {
      return _handleDioError(e);
    } catch (e) {
      Logger.error('Error getting recent activities: $e', error: e);
      debugPrint('Error getting recent activities: $e');
      return left(Failure(
        message: 'Failed to get recent activities',
        code: 'server_error',
      ));
    }
  }

  @override
  Future<Either<Failure, List<QuickStatsEntity>>> getQuickStats(
      String userId) async {
    try {
      Logger.info('Getting quick stats for user: $userId');

      final response = await _apiClient.get(
        ApiConfig.dashboardQuickStats,
        queryParameters: {'user_id': userId},
      );

      if (response.statusCode == 200) {
        final responseData = response.data;
        final statsData = responseData['quick_stats'] ??
            responseData['stats'] ??
            responseData['data'] ??
            [];

        final stats = (statsData as List<dynamic>)
            .map((doc) => QuickStatsModel.fromJson(doc as Map<String, dynamic>))
            .toList();

        Logger.info('Successfully fetched ${stats.length} quick stats');
        return right(stats);
      } else {
        final errorMessage =
            response.data['message'] ?? 'Failed to get quick stats';
        final errorCode = response.data['code'] ?? 'quick_stats_fetch_failed';
        Logger.warning('Failed to get quick stats: $errorMessage');
        return left(Failure(message: errorMessage, code: errorCode));
      }
    } on DioException catch (e) {
      return _handleDioError(e);
    } catch (e) {
      Logger.error('Error getting quick stats: $e', error: e);
      debugPrint('Error getting quick stats: $e');
      return left(Failure(
        message: 'Failed to get quick stats',
        code: 'server_error',
      ));
    }
  }

  @override
  Future<Either<Failure, List<UpcomingScheduleEntity>>> getUpcomingSchedules(
    String userId, {
    int limit = 5,
  }) async {
    try {
      Logger.info(
          'Getting upcoming schedules for user: $userId, limit: $limit');

      final response = await _apiClient.get(
        ApiConfig.dashboardUpcomingSchedules,
        queryParameters: {
          'user_id': userId,
          'limit': limit.toString(),
        },
      );

      if (response.statusCode == 200) {
        final responseData = response.data;
        final schedulesData =
            responseData['schedules'] ?? responseData['data'] ?? [];

        final schedules = (schedulesData as List<dynamic>)
            .map((doc) =>
                UpcomingScheduleModel.fromJson(doc as Map<String, dynamic>))
            .toList();

        Logger.info(
            'Successfully fetched ${schedules.length} upcoming schedules');
        return right(schedules);
      } else {
        final errorMessage =
            response.data['message'] ?? 'Failed to get upcoming schedules';
        final errorCode = response.data['code'] ?? 'schedules_fetch_failed';
        Logger.warning('Failed to get upcoming schedules: $errorMessage');
        return left(Failure(message: errorMessage, code: errorCode));
      }
    } on DioException catch (e) {
      return _handleDioError(e);
    } catch (e) {
      Logger.error('Error getting upcoming schedules: $e', error: e);
      debugPrint('Error getting upcoming schedules: $e');
      return left(Failure(
        message: 'Failed to get upcoming schedules',
        code: 'server_error',
      ));
    }
  }

  @override
  Future<Either<Failure, Map<String, dynamic>>> getMonthlyStats(
    String userId,
    int year,
    int month,
  ) async {
    try {
      Logger.info(
          'Getting monthly stats for user: $userId, year: $year, month: $month');

      final response = await _apiClient.get(
        ApiConfig.dashboardMonthlyStats,
        queryParameters: {
          'user_id': userId,
          'year': year.toString(),
          'month': month.toString(),
        },
      );

      if (response.statusCode == 200) {
        final responseData = response.data;
        final stats = responseData['stats'] ?? responseData['data'] ?? {};

        Logger.info('Successfully fetched monthly stats');
        return right(Map<String, dynamic>.from(stats));
      } else {
        final errorMessage =
            response.data['message'] ?? 'Failed to get monthly stats';
        final errorCode = response.data['code'] ?? 'monthly_stats_fetch_failed';
        Logger.warning('Failed to get monthly stats: $errorMessage');
        return left(Failure(message: errorMessage, code: errorCode));
      }
    } on DioException catch (e) {
      return _handleDioError(e);
    } catch (e) {
      Logger.error('Error getting monthly stats: $e', error: e);
      debugPrint('Error getting monthly stats: $e');
      return left(Failure(
        message: 'Failed to get monthly stats',
        code: 'server_error',
      ));
    }
  }

  @override
  Future<Either<Failure, Map<String, dynamic>>> getWeeklyStats(
    String userId,
    DateTime weekStart,
  ) async {
    try {
      Logger.info(
          'Getting weekly stats for user: $userId, week start: $weekStart');

      final response = await _apiClient.get(
        ApiConfig.dashboardWeeklyStats,
        queryParameters: {
          'user_id': userId,
          'week_start': weekStart.toIso8601String(),
        },
      );

      if (response.statusCode == 200) {
        final responseData = response.data;
        final stats = responseData['stats'] ?? responseData['data'] ?? {};

        Logger.info('Successfully fetched weekly stats');
        return right(Map<String, dynamic>.from(stats));
      } else {
        final errorMessage =
            response.data['message'] ?? 'Failed to get weekly stats';
        final errorCode = response.data['code'] ?? 'weekly_stats_fetch_failed';
        Logger.warning('Failed to get weekly stats: $errorMessage');
        return left(Failure(message: errorMessage, code: errorCode));
      }
    } on DioException catch (e) {
      return _handleDioError(e);
    } catch (e) {
      Logger.error('Error getting weekly stats: $e', error: e);
      debugPrint('Error getting weekly stats: $e');
      return left(Failure(
        message: 'Failed to get weekly stats',
        code: 'server_error',
      ));
    }
  }

  @override
  Future<Either<Failure, Map<String, dynamic>>> getTodayAttendanceStatus(
      String userId) async {
    try {
      Logger.info('Getting today attendance status for user: $userId');

      final response = await _apiClient.get(
        ApiConfig.dashboardTodayAttendance,
        queryParameters: {'user_id': userId},
      );

      if (response.statusCode == 200) {
        final responseData = response.data;
        final status = responseData['status'] ?? responseData['data'] ?? {};

        Logger.info('Successfully fetched today attendance status');
        return right(Map<String, dynamic>.from(status));
      } else {
        final errorMessage =
            response.data['message'] ?? 'Failed to get today attendance status';
        final errorCode =
            response.data['code'] ?? 'attendance_status_fetch_failed';
        Logger.warning('Failed to get today attendance status: $errorMessage');
        return left(Failure(message: errorMessage, code: errorCode));
      }
    } on DioException catch (e) {
      return _handleDioError(e);
    } catch (e) {
      Logger.error('Error getting today attendance status: $e', error: e);
      debugPrint('Error getting today attendance status: $e');
      return left(Failure(
        message: 'Failed to get today attendance status',
        code: 'server_error',
      ));
    }
  }

  @override
  Stream<Either<Failure, MainDashboardEntity>> getMainDashboardStream(
      String userId) async* {
    try {
      Logger.info('Starting main dashboard stream for user: $userId');

      // Poll the API every 5 seconds for updates
      while (true) {
        final result = await getMainDashboard(userId);
        yield result;
        await Future.delayed(const Duration(seconds: 5));
      }
    } catch (e) {
      Logger.error('Error in main dashboard stream: $e', error: e);
      yield left(Failure(
        message: 'Failed to stream dashboard data',
        code: 'server_error',
      ));
    }
  }

  @override
  Future<Either<Failure, MainDashboardEntity>> refreshDashboard(
      String userId) async {
    try {
      Logger.info('Refreshing dashboard for user: $userId');

      final response = await _apiClient.post(
        ApiConfig.dashboardRefresh,
        data: {'user_id': userId},
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
        final responseData = response.data;
        final dashboardData =
            responseData['dashboard'] ?? responseData['data'] ?? responseData;

        final dashboard = MainDashboardModel.fromJson(dashboardData);
        Logger.info('Successfully refreshed dashboard data');
        return right(dashboard);
      } else {
        final errorMessage =
            response.data['message'] ?? 'Failed to refresh dashboard';
        final errorCode = response.data['code'] ?? 'dashboard_refresh_failed';
        Logger.warning('Failed to refresh dashboard: $errorMessage');
        return left(Failure(message: errorMessage, code: errorCode));
      }
    } on DioException catch (e) {
      return _handleDioError(e);
    } catch (e) {
      Logger.error('Error refreshing dashboard: $e', error: e);
      debugPrint('Error refreshing dashboard: $e');
      return left(Failure(
        message: 'Failed to refresh dashboard data',
        code: 'server_error',
      ));
    }
  }

  @override
  Future<Either<Failure, Map<String, dynamic>>> getDashboardAnalytics(
    String userId, {
    String period = 'monthly',
  }) async {
    try {
      Logger.info(
          'Getting dashboard analytics for user: $userId, period: $period');

      final response = await _apiClient.get(
        ApiConfig.dashboardAnalytics,
        queryParameters: {
          'user_id': userId,
          'period': period,
        },
      );

      if (response.statusCode == 200) {
        final responseData = response.data;
        final analytics =
            responseData['analytics'] ?? responseData['data'] ?? {};

        Logger.info('Successfully fetched dashboard analytics');
        return right(Map<String, dynamic>.from(analytics));
      } else {
        final errorMessage =
            response.data['message'] ?? 'Failed to get dashboard analytics';
        final errorCode = response.data['code'] ?? 'analytics_fetch_failed';
        Logger.warning('Failed to get dashboard analytics: $errorMessage');
        return left(Failure(message: errorMessage, code: errorCode));
      }
    } on DioException catch (e) {
      return _handleDioError(e);
    } catch (e) {
      Logger.error('Error getting dashboard analytics: $e', error: e);
      debugPrint('Error getting dashboard analytics: $e');
      return left(Failure(
        message: 'Failed to get dashboard analytics',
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
            details: responseData['errors'],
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
            details: 'Unexpected error occurred',
          ));
      }
    } else {
      // Network error or timeout
      if (error.type == DioExceptionType.connectionTimeout ||
          error.type == DioExceptionType.receiveTimeout ||
          error.type == DioExceptionType.sendTimeout) {
        return left(Failure(
          message: 'Request timeout. Please try again.',
          code: 'timeout',
          details: error.message,
        ));
      } else if (error.type == DioExceptionType.connectionError) {
        return left(Failure(
          message: 'Network error. Please check your connection.',
          code: 'network_error',
          details: error.message,
        ));
      } else {
        return left(Failure(
          message: 'An unexpected error occurred',
          code: 'unknown_error',
          details: error.message,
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
