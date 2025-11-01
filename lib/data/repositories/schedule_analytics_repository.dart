import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import '../../core/config/api_config.dart';
import '../../core/network/api_client.dart';
import '../../core/utils/logger.dart';
import '../../domain/entities/schedule_analytics_entity.dart';
import '../../domain/entities/schedule_report_entity.dart';
import '../../domain/entities/schedule_utilization_entity.dart';
import '../../domain/failures/failure.dart';
import '../../domain/repositories/schedule_analytics_repository.dart';
import '../models/schedule_analytics_model.dart';
import '../models/schedule_report_model.dart';
import '../models/schedule_utilization_model.dart';

class ScheduleAnalyticsRepository implements IScheduleAnalyticsRepository {
  final ApiClient _apiClient;

  ScheduleAnalyticsRepository(this._apiClient);

  @override
  Future<Either<Failure, List<ScheduleAnalyticsEntity>>> getAnalyticsByUser({
    required String userId,
    String? subjectId,
    String? classId,
    DateTime? startDate,
    DateTime? endDate,
  }) async {
    try {
      Logger.info('Getting schedule analytics for user: $userId');

      final queryParams = <String, dynamic>{
        'user_id': userId,
      };

      if (subjectId != null) {
        queryParams['subject_id'] = subjectId;
      }
      if (classId != null) {
        queryParams['class_id'] = classId;
      }
      if (startDate != null) {
        queryParams['start_date'] = startDate.toIso8601String().split('T')[0];
      }
      if (endDate != null) {
        queryParams['end_date'] = endDate.toIso8601String().split('T')[0];
      }

      final response = await _apiClient.get(
        ApiConfig.scheduleAnalyticsByUser,
        queryParameters: queryParams,
      );

      if (response.statusCode == 200) {
        final responseData = response.data;
        final analyticsList = responseData['analytics'] ??
            responseData['data'] ??
            (responseData is List ? responseData : []);

        final analytics = (analyticsList as List)
            .map((json) => ScheduleAnalyticsModel.fromJson(json).toDomain())
            .toList();

        Logger.info(
            'Successfully fetched ${analytics.length} analytics records');
        return right(analytics);
      } else {
        final errorMessage =
            response.data['message'] ?? 'Failed to get schedule analytics';
        final errorCode = response.data['code'] ?? 'get_analytics_failed';
        return left(Failure(message: errorMessage, code: errorCode));
      }
    } on DioException catch (e) {
      return _handleDioError<List<ScheduleAnalyticsEntity>>(e);
    } catch (e) {
      Logger.error('Error in getAnalyticsByUser: $e', error: e);
      debugPrint('Error in getAnalyticsByUser: $e');
      return left(Failure(
        message: 'Failed to get schedule analytics',
        code: 'server_error',
      ));
    }
  }

  @override
  Future<Either<Failure, List<ScheduleAnalyticsEntity>>> getAnalyticsByClass({
    required String classId,
    String? subjectId,
    DateTime? startDate,
    DateTime? endDate,
  }) async {
    try {
      Logger.info('Getting schedule analytics for class: $classId');

      final queryParams = <String, dynamic>{
        'class_id': classId,
      };

      if (subjectId != null) {
        queryParams['subject_id'] = subjectId;
      }
      if (startDate != null) {
        queryParams['start_date'] = startDate.toIso8601String().split('T')[0];
      }
      if (endDate != null) {
        queryParams['end_date'] = endDate.toIso8601String().split('T')[0];
      }

      final response = await _apiClient.get(
        ApiConfig.scheduleAnalyticsByClass,
        queryParameters: queryParams,
      );

      if (response.statusCode == 200) {
        final responseData = response.data;
        final analyticsList = responseData['analytics'] ??
            responseData['data'] ??
            (responseData is List ? responseData : []);

        final analytics = (analyticsList as List)
            .map((json) => ScheduleAnalyticsModel.fromJson(json).toDomain())
            .toList();

        Logger.info(
            'Successfully fetched ${analytics.length} analytics records');
        return right(analytics);
      } else {
        final errorMessage =
            response.data['message'] ?? 'Failed to get class analytics';
        final errorCode = response.data['code'] ?? 'get_analytics_failed';
        return left(Failure(message: errorMessage, code: errorCode));
      }
    } on DioException catch (e) {
      return _handleDioError<List<ScheduleAnalyticsEntity>>(e);
    } catch (e) {
      Logger.error('Error in getAnalyticsByClass: $e', error: e);
      debugPrint('Error in getAnalyticsByClass: $e');
      return left(Failure(
        message: 'Failed to get class analytics',
        code: 'server_error',
      ));
    }
  }

  @override
  Future<Either<Failure, List<ScheduleAnalyticsEntity>>> getAnalyticsBySubject({
    required String subjectId,
    String? classId,
    DateTime? startDate,
    DateTime? endDate,
  }) async {
    try {
      Logger.info('Getting schedule analytics for subject: $subjectId');

      final queryParams = <String, dynamic>{
        'subject_id': subjectId,
      };

      if (classId != null) {
        queryParams['class_id'] = classId;
      }
      if (startDate != null) {
        queryParams['start_date'] = startDate.toIso8601String().split('T')[0];
      }
      if (endDate != null) {
        queryParams['end_date'] = endDate.toIso8601String().split('T')[0];
      }

      final response = await _apiClient.get(
        ApiConfig.scheduleAnalyticsBySubject,
        queryParameters: queryParams,
      );

      if (response.statusCode == 200) {
        final responseData = response.data;
        final analyticsList = responseData['analytics'] ??
            responseData['data'] ??
            (responseData is List ? responseData : []);

        final analytics = (analyticsList as List)
            .map((json) => ScheduleAnalyticsModel.fromJson(json).toDomain())
            .toList();

        Logger.info(
            'Successfully fetched ${analytics.length} analytics records');
        return right(analytics);
      } else {
        final errorMessage =
            response.data['message'] ?? 'Failed to get subject analytics';
        final errorCode = response.data['code'] ?? 'get_analytics_failed';
        return left(Failure(message: errorMessage, code: errorCode));
      }
    } on DioException catch (e) {
      return _handleDioError<List<ScheduleAnalyticsEntity>>(e);
    } catch (e) {
      Logger.error('Error in getAnalyticsBySubject: $e', error: e);
      debugPrint('Error in getAnalyticsBySubject: $e');
      return left(Failure(
        message: 'Failed to get subject analytics',
        code: 'server_error',
      ));
    }
  }

  @override
  Future<Either<Failure, ScheduleAnalyticsEntity>> getAnalyticsById(
      String analyticsId) async {
    try {
      Logger.info('Getting schedule analytics by ID: $analyticsId');

      final response = await _apiClient.get(
        ApiConfig.scheduleAnalyticsById(analyticsId),
      );

      if (response.statusCode == 200) {
        final responseData = response.data;
        final analyticsData =
            responseData['analytics'] ?? responseData['data'] ?? responseData;

        final analytics =
            ScheduleAnalyticsModel.fromJson(analyticsData).toDomain();
        Logger.info('Successfully fetched schedule analytics');
        return right(analytics);
      } else {
        final errorMessage =
            response.data['message'] ?? 'Schedule analytics not found';
        final errorCode = response.data['code'] ?? 'not_found';
        return left(Failure(message: errorMessage, code: errorCode));
      }
    } on DioException catch (e) {
      if (e.response?.statusCode == 404) {
        return left(Failure(
          message: 'Schedule analytics not found',
          code: 'not_found',
        ));
      }
      return _handleDioError<ScheduleAnalyticsEntity>(e);
    } catch (e) {
      Logger.error('Error in getAnalyticsById: $e', error: e);
      debugPrint('Error in getAnalyticsById: $e');
      return left(Failure(
        message: 'Failed to get analytics',
        code: 'server_error',
      ));
    }
  }

  @override
  Future<Either<Failure, ScheduleAnalyticsEntity>> calculateAnalytics({
    required String userId,
    required String subjectId,
    required String classId,
    required DateTime date,
  }) async {
    try {
      Logger.info(
          'Calculating schedule analytics for user: $userId, subject: $subjectId, class: $classId, date: $date');

      final response = await _apiClient.post(
        ApiConfig.scheduleAnalyticsCalculate,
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
            ScheduleAnalyticsModel.fromJson(analyticsData).toDomain();
        Logger.info('Analytics calculated successfully');
        return right(analytics);
      } else {
        final errorMessage =
            response.data['message'] ?? 'Failed to calculate analytics';
        final errorCode = response.data['code'] ?? 'calculate_failed';
        return left(Failure(message: errorMessage, code: errorCode));
      }
    } on DioException catch (e) {
      return _handleDioError<ScheduleAnalyticsEntity>(e);
    } catch (e) {
      Logger.error('Error in calculateAnalytics: $e', error: e);
      debugPrint('Error in calculateAnalytics: $e');
      return left(Failure(
        message: 'Failed to calculate analytics',
        code: 'server_error',
      ));
    }
  }

  @override
  Future<Either<Failure, Unit>> deleteAnalytics(String analyticsId) async {
    try {
      Logger.info('Deleting schedule analytics: $analyticsId');

      final response = await _apiClient.delete(
        ApiConfig.scheduleAnalyticsById(analyticsId),
      );

      if (response.statusCode == 200 || response.statusCode == 204) {
        Logger.info('Successfully deleted schedule analytics: $analyticsId');
        return right(unit);
      } else {
        final errorMessage =
            response.data['message'] ?? 'Failed to delete analytics';
        final errorCode = response.data['code'] ?? 'delete_failed';
        return left(Failure(message: errorMessage, code: errorCode));
      }
    } on DioException catch (e) {
      return _handleDioError<Unit>(e);
    } catch (e) {
      Logger.error('Error in deleteAnalytics: $e', error: e);
      debugPrint('Error in deleteAnalytics: $e');
      return left(Failure(
        message: 'Failed to delete analytics',
        code: 'server_error',
      ));
    }
  }

  @override
  Future<Either<Failure, List<ScheduleReportEntity>>> getReportsByUser({
    required String userId,
    String? reportType,
    int? limit,
    int? offset,
  }) async {
    try {
      Logger.info('Getting schedule reports for user: $userId');

      final queryParams = <String, dynamic>{
        'user_id': userId,
      };

      if (reportType != null) {
        queryParams['report_type'] = reportType;
      }
      if (limit != null) {
        queryParams['limit'] = limit;
      }
      if (offset != null) {
        queryParams['offset'] = offset;
      }

      final response = await _apiClient.get(
        ApiConfig.scheduleReportsByUser,
        queryParameters: queryParams,
      );

      if (response.statusCode == 200) {
        final responseData = response.data;
        final reportsList = responseData['reports'] ??
            responseData['data'] ??
            (responseData is List ? responseData : []);

        final reports = (reportsList as List)
            .map((json) => ScheduleReportModel.fromJson(json).toDomain())
            .toList();

        Logger.info('Successfully fetched ${reports.length} reports');
        return right(reports);
      } else {
        final errorMessage =
            response.data['message'] ?? 'Failed to get reports';
        final errorCode = response.data['code'] ?? 'get_reports_failed';
        return left(Failure(message: errorMessage, code: errorCode));
      }
    } on DioException catch (e) {
      return _handleDioError<List<ScheduleReportEntity>>(e);
    } catch (e) {
      Logger.error('Error in getReportsByUser: $e', error: e);
      debugPrint('Error in getReportsByUser: $e');
      return left(Failure(
        message: 'Failed to get reports',
        code: 'server_error',
      ));
    }
  }

  @override
  Future<Either<Failure, ScheduleReportEntity>> getReportById(
      String reportId) async {
    try {
      Logger.info('Getting schedule report by ID: $reportId');

      final response = await _apiClient.get(
        ApiConfig.scheduleReportById(reportId),
      );

      if (response.statusCode == 200) {
        final responseData = response.data;
        final reportData =
            responseData['report'] ?? responseData['data'] ?? responseData;

        final report = ScheduleReportModel.fromJson(reportData).toDomain();
        Logger.info('Successfully fetched schedule report');
        return right(report);
      } else {
        final errorMessage =
            response.data['message'] ?? 'Schedule report not found';
        final errorCode = response.data['code'] ?? 'not_found';
        return left(Failure(message: errorMessage, code: errorCode));
      }
    } on DioException catch (e) {
      if (e.response?.statusCode == 404) {
        return left(Failure(
          message: 'Schedule report not found',
          code: 'not_found',
        ));
      }
      return _handleDioError<ScheduleReportEntity>(e);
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
  Future<Either<Failure, ScheduleReportEntity>> generateReport({
    required String title,
    required String description,
    required String reportType,
    required String generatedBy,
    required Map<String, dynamic> filters,
  }) async {
    try {
      Logger.info('Generating schedule report of type: $reportType');

      final response = await _apiClient.post(
        ApiConfig.scheduleReportsGenerate,
        data: {
          'title': title,
          'description': description,
          'report_type': reportType,
          'generated_by': generatedBy,
          'filters': filters,
        },
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
        final responseData = response.data;
        final reportData =
            responseData['report'] ?? responseData['data'] ?? responseData;

        final report = ScheduleReportModel.fromJson(reportData).toDomain();
        Logger.info('Report generated successfully with ID: ${report.id}');
        return right(report);
      } else {
        final errorMessage =
            response.data['message'] ?? 'Failed to generate report';
        final errorCode = response.data['code'] ?? 'generate_failed';
        return left(Failure(message: errorMessage, code: errorCode));
      }
    } on DioException catch (e) {
      return _handleDioError<ScheduleReportEntity>(e);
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
  Future<Either<Failure, ScheduleReportEntity>> updateReport({
    required String reportId,
    String? title,
    String? description,
    Map<String, dynamic>? data,
    String? filePath,
    bool? isPublic,
    DateTime? expiresAt,
  }) async {
    try {
      Logger.info('Updating schedule report: $reportId');

      final updateData = <String, dynamic>{};
      if (title != null) updateData['title'] = title;
      if (description != null) updateData['description'] = description;
      if (data != null) updateData['data'] = data;
      if (filePath != null) updateData['file_path'] = filePath;
      if (isPublic != null) updateData['is_public'] = isPublic;
      if (expiresAt != null) {
        updateData['expires_at'] = expiresAt.toIso8601String();
      }

      final response = await _apiClient.put(
        ApiConfig.scheduleReportById(reportId),
        data: updateData,
      );

      if (response.statusCode == 200) {
        final responseData = response.data;
        final reportData =
            responseData['report'] ?? responseData['data'] ?? responseData;

        final report = ScheduleReportModel.fromJson(reportData).toDomain();
        Logger.info('Successfully updated schedule report: $reportId');
        return right(report);
      } else {
        final errorMessage =
            response.data['message'] ?? 'Schedule report not found';
        final errorCode = response.data['code'] ?? 'not_found';
        return left(Failure(message: errorMessage, code: errorCode));
      }
    } on DioException catch (e) {
      if (e.response?.statusCode == 404) {
        return left(Failure(
          message: 'Schedule report not found',
          code: 'not_found',
        ));
      }
      return _handleDioError<ScheduleReportEntity>(e);
    } catch (e) {
      Logger.error('Error in updateReport: $e', error: e);
      debugPrint('Error in updateReport: $e');
      return left(Failure(
        message: 'Failed to update report',
        code: 'server_error',
      ));
    }
  }

  @override
  Future<Either<Failure, Unit>> deleteReport(String reportId) async {
    try {
      Logger.info('Deleting schedule report: $reportId');

      final response = await _apiClient.delete(
        ApiConfig.scheduleReportById(reportId),
      );

      if (response.statusCode == 200 || response.statusCode == 204) {
        Logger.info('Successfully deleted schedule report: $reportId');
        return right(unit);
      } else {
        final errorMessage =
            response.data['message'] ?? 'Failed to delete report';
        final errorCode = response.data['code'] ?? 'delete_failed';
        return left(Failure(message: errorMessage, code: errorCode));
      }
    } on DioException catch (e) {
      return _handleDioError<Unit>(e);
    } catch (e) {
      Logger.error('Error in deleteReport: $e', error: e);
      debugPrint('Error in deleteReport: $e');
      return left(Failure(
        message: 'Failed to delete report',
        code: 'server_error',
      ));
    }
  }

  @override
  Future<Either<Failure, List<ScheduleUtilizationEntity>>>
      getUtilizationByRoom({
    required String roomId,
    String? dayOfWeek,
    DateTime? startDate,
    DateTime? endDate,
  }) async {
    try {
      Logger.info('Getting utilization by room: $roomId');

      final queryParams = <String, dynamic>{
        'room_id': roomId,
      };

      if (dayOfWeek != null) {
        queryParams['day_of_week'] = dayOfWeek.toLowerCase();
      }
      if (startDate != null) {
        queryParams['start_date'] = startDate.toIso8601String().split('T')[0];
      }
      if (endDate != null) {
        queryParams['end_date'] = endDate.toIso8601String().split('T')[0];
      }

      final response = await _apiClient.get(
        ApiConfig.scheduleUtilizationByRoom,
        queryParameters: queryParams,
      );

      if (response.statusCode == 200) {
        final responseData = response.data;
        final utilizationList = responseData['utilization'] ??
            responseData['data'] ??
            (responseData is List ? responseData : []);

        final utilization = (utilizationList as List)
            .map((json) => ScheduleUtilizationModel.fromJson(json).toDomain())
            .toList();

        Logger.info(
            'Successfully fetched ${utilization.length} utilization records');
        return right(utilization);
      } else {
        final errorMessage =
            response.data['message'] ?? 'Failed to get room utilization';
        final errorCode = response.data['code'] ?? 'get_utilization_failed';
        return left(Failure(message: errorMessage, code: errorCode));
      }
    } on DioException catch (e) {
      return _handleDioError<List<ScheduleUtilizationEntity>>(e);
    } catch (e) {
      Logger.error('Error in getUtilizationByRoom: $e', error: e);
      debugPrint('Error in getUtilizationByRoom: $e');
      return left(Failure(
        message: 'Failed to get room utilization',
        code: 'server_error',
      ));
    }
  }

  @override
  Future<Either<Failure, List<ScheduleUtilizationEntity>>> getUtilizationByDay({
    required String dayOfWeek,
    DateTime? date,
  }) async {
    try {
      Logger.info('Getting utilization by day: $dayOfWeek');

      final queryParams = <String, dynamic>{
        'day_of_week': dayOfWeek.toLowerCase(),
      };

      if (date != null) {
        queryParams['date'] = date.toIso8601String().split('T')[0];
      }

      final response = await _apiClient.get(
        ApiConfig.scheduleUtilizationByDay,
        queryParameters: queryParams,
      );

      if (response.statusCode == 200) {
        final responseData = response.data;
        final utilizationList = responseData['utilization'] ??
            responseData['data'] ??
            (responseData is List ? responseData : []);

        final utilization = (utilizationList as List)
            .map((json) => ScheduleUtilizationModel.fromJson(json).toDomain())
            .toList();

        Logger.info(
            'Successfully fetched ${utilization.length} utilization records');
        return right(utilization);
      } else {
        final errorMessage =
            response.data['message'] ?? 'Failed to get day utilization';
        final errorCode = response.data['code'] ?? 'get_utilization_failed';
        return left(Failure(message: errorMessage, code: errorCode));
      }
    } on DioException catch (e) {
      return _handleDioError<List<ScheduleUtilizationEntity>>(e);
    } catch (e) {
      Logger.error('Error in getUtilizationByDay: $e', error: e);
      debugPrint('Error in getUtilizationByDay: $e');
      return left(Failure(
        message: 'Failed to get day utilization',
        code: 'server_error',
      ));
    }
  }

  @override
  Future<Either<Failure, List<ScheduleUtilizationEntity>>>
      getUtilizationByTimeSlot({
    required String timeSlot,
    DateTime? date,
  }) async {
    try {
      Logger.info('Getting utilization by time slot: $timeSlot');

      final queryParams = <String, dynamic>{
        'time_slot': timeSlot,
      };

      if (date != null) {
        queryParams['date'] = date.toIso8601String().split('T')[0];
      }

      final response = await _apiClient.get(
        ApiConfig.scheduleUtilizationByTimeSlot,
        queryParameters: queryParams,
      );

      if (response.statusCode == 200) {
        final responseData = response.data;
        final utilizationList = responseData['utilization'] ??
            responseData['data'] ??
            (responseData is List ? responseData : []);

        final utilization = (utilizationList as List)
            .map((json) => ScheduleUtilizationModel.fromJson(json).toDomain())
            .toList();

        Logger.info(
            'Successfully fetched ${utilization.length} utilization records');
        return right(utilization);
      } else {
        final errorMessage =
            response.data['message'] ?? 'Failed to get time slot utilization';
        final errorCode = response.data['code'] ?? 'get_utilization_failed';
        return left(Failure(message: errorMessage, code: errorCode));
      }
    } on DioException catch (e) {
      return _handleDioError<List<ScheduleUtilizationEntity>>(e);
    } catch (e) {
      Logger.error('Error in getUtilizationByTimeSlot: $e', error: e);
      debugPrint('Error in getUtilizationByTimeSlot: $e');
      return left(Failure(
        message: 'Failed to get time slot utilization',
        code: 'server_error',
      ));
    }
  }

  @override
  Future<Either<Failure, ScheduleUtilizationEntity>> calculateUtilization({
    required String roomId,
    required String dayOfWeek,
    required String timeSlot,
    required DateTime date,
  }) async {
    try {
      Logger.info(
          'Calculating utilization for room: $roomId, day: $dayOfWeek, time: $timeSlot');

      final response = await _apiClient.post(
        ApiConfig.scheduleUtilizationCalculate,
        data: {
          'room_id': roomId,
          'day_of_week': dayOfWeek.toLowerCase(),
          'time_slot': timeSlot,
          'date': date.toIso8601String().split('T')[0],
        },
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
        final responseData = response.data;
        final utilizationData =
            responseData['utilization'] ?? responseData['data'] ?? responseData;

        final utilization =
            ScheduleUtilizationModel.fromJson(utilizationData).toDomain();
        Logger.info('Utilization calculated successfully');
        return right(utilization);
      } else {
        final errorMessage =
            response.data['message'] ?? 'Failed to calculate utilization';
        final errorCode = response.data['code'] ?? 'calculate_failed';
        return left(Failure(message: errorMessage, code: errorCode));
      }
    } on DioException catch (e) {
      return _handleDioError<ScheduleUtilizationEntity>(e);
    } catch (e) {
      Logger.error('Error in calculateUtilization: $e', error: e);
      debugPrint('Error in calculateUtilization: $e');
      return left(Failure(
        message: 'Failed to calculate utilization',
        code: 'server_error',
      ));
    }
  }

  @override
  Future<Either<Failure, Map<String, dynamic>>> getDashboardStats({
    required String userId,
    DateTime? startDate,
    DateTime? endDate,
  }) async {
    try {
      Logger.info('Getting dashboard stats for user: $userId');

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
        ApiConfig.scheduleAnalyticsDashboardStats,
        queryParameters: queryParams,
      );

      if (response.statusCode == 200) {
        final responseData = response.data;
        final stats =
            responseData['stats'] ?? responseData['data'] ?? responseData;

        return right(Map<String, dynamic>.from(stats));
      } else {
        final errorMessage =
            response.data['message'] ?? 'Failed to get dashboard stats';
        final errorCode = response.data['code'] ?? 'get_stats_failed';
        return left(Failure(message: errorMessage, code: errorCode));
      }
    } on DioException catch (e) {
      return _handleDioError<Map<String, dynamic>>(e);
    } catch (e) {
      Logger.error('Error in getDashboardStats: $e', error: e);
      debugPrint('Error in getDashboardStats: $e');
      return left(Failure(
        message: 'Failed to get dashboard stats',
        code: 'server_error',
      ));
    }
  }

  @override
  Future<Either<Failure, Map<String, dynamic>>> getClassPerformance({
    required String classId,
    DateTime? startDate,
    DateTime? endDate,
  }) async {
    try {
      Logger.info('Getting class performance for class: $classId');

      final queryParams = <String, dynamic>{
        'class_id': classId,
      };

      if (startDate != null) {
        queryParams['start_date'] = startDate.toIso8601String().split('T')[0];
      }
      if (endDate != null) {
        queryParams['end_date'] = endDate.toIso8601String().split('T')[0];
      }

      final response = await _apiClient.get(
        ApiConfig.scheduleAnalyticsClassPerformance,
        queryParameters: queryParams,
      );

      if (response.statusCode == 200) {
        final responseData = response.data;
        final performance =
            responseData['performance'] ?? responseData['data'] ?? responseData;

        return right(Map<String, dynamic>.from(performance));
      } else {
        final errorMessage =
            response.data['message'] ?? 'Failed to get class performance';
        final errorCode = response.data['code'] ?? 'get_performance_failed';
        return left(Failure(message: errorMessage, code: errorCode));
      }
    } on DioException catch (e) {
      return _handleDioError<Map<String, dynamic>>(e);
    } catch (e) {
      Logger.error('Error in getClassPerformance: $e', error: e);
      debugPrint('Error in getClassPerformance: $e');
      return left(Failure(
        message: 'Failed to get class performance',
        code: 'server_error',
      ));
    }
  }

  @override
  Future<Either<Failure, Map<String, dynamic>>> getTeacherWorkload({
    required String teacherId,
    DateTime? startDate,
    DateTime? endDate,
  }) async {
    try {
      Logger.info('Getting teacher workload for teacher: $teacherId');

      final queryParams = <String, dynamic>{
        'teacher_id': teacherId,
      };

      if (startDate != null) {
        queryParams['start_date'] = startDate.toIso8601String().split('T')[0];
      }
      if (endDate != null) {
        queryParams['end_date'] = endDate.toIso8601String().split('T')[0];
      }

      final response = await _apiClient.get(
        ApiConfig.scheduleAnalyticsTeacherWorkload,
        queryParameters: queryParams,
      );

      if (response.statusCode == 200) {
        final responseData = response.data;
        final workload =
            responseData['workload'] ?? responseData['data'] ?? responseData;

        return right(Map<String, dynamic>.from(workload));
      } else {
        final errorMessage =
            response.data['message'] ?? 'Failed to get teacher workload';
        final errorCode = response.data['code'] ?? 'get_workload_failed';
        return left(Failure(message: errorMessage, code: errorCode));
      }
    } on DioException catch (e) {
      return _handleDioError<Map<String, dynamic>>(e);
    } catch (e) {
      Logger.error('Error in getTeacherWorkload: $e', error: e);
      debugPrint('Error in getTeacherWorkload: $e');
      return left(Failure(
        message: 'Failed to get teacher workload',
        code: 'server_error',
      ));
    }
  }

  @override
  Future<Either<Failure, Map<String, dynamic>>> getRoomEfficiency({
    DateTime? startDate,
    DateTime? endDate,
  }) async {
    try {
      Logger.info('Getting room efficiency');

      final queryParams = <String, dynamic>{};

      if (startDate != null) {
        queryParams['start_date'] = startDate.toIso8601String().split('T')[0];
      }
      if (endDate != null) {
        queryParams['end_date'] = endDate.toIso8601String().split('T')[0];
      }

      final response = await _apiClient.get(
        ApiConfig.scheduleAnalyticsRoomEfficiency,
        queryParameters: queryParams,
      );

      if (response.statusCode == 200) {
        final responseData = response.data;
        final efficiency =
            responseData['efficiency'] ?? responseData['data'] ?? responseData;

        return right(Map<String, dynamic>.from(efficiency));
      } else {
        final errorMessage =
            response.data['message'] ?? 'Failed to get room efficiency';
        final errorCode = response.data['code'] ?? 'get_efficiency_failed';
        return left(Failure(message: errorMessage, code: errorCode));
      }
    } on DioException catch (e) {
      return _handleDioError<Map<String, dynamic>>(e);
    } catch (e) {
      Logger.error('Error in getRoomEfficiency: $e', error: e);
      debugPrint('Error in getRoomEfficiency: $e');
      return left(Failure(
        message: 'Failed to get room efficiency',
        code: 'server_error',
      ));
    }
  }

  // Helper method to handle Dio errors
  Either<Failure, T> _handleDioError<T>(DioException e) {
    if (e.response != null) {
      final statusCode = e.response!.statusCode;
      final responseData = e.response!.data;

      final errorMessage = responseData is Map<String, dynamic>
          ? (responseData['message'] ?? _getDefaultErrorMessage(statusCode))
          : _getDefaultErrorMessage(statusCode);

      final errorCode = responseData is Map<String, dynamic>
          ? (responseData['code'] ?? _getDefaultErrorCode(statusCode))
          : _getDefaultErrorCode(statusCode);

      Logger.error('Dio error: $errorMessage (code: $errorCode)');
      return left<Failure, T>(Failure(message: errorMessage, code: errorCode));
    } else {
      // Network error or timeout
      final errorMessage = e.message ?? 'Network error occurred';
      Logger.error('Network error: $errorMessage');
      return left<Failure, T>(Failure(
        message: errorMessage,
        code: 'network_error',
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
        return 'Resource not found';
      case 409:
        return 'Conflict occurred';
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
