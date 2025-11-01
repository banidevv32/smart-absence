import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import '../../core/config/api_config.dart';
import '../../core/network/api_client.dart';
import '../../core/utils/logger.dart';
import '../../domain/entities/subject_analytics_entity.dart';
import '../../domain/entities/subject_report_entity.dart';
import '../../domain/entities/subject_utilization_entity.dart';
import '../../domain/failures/failure.dart';
import '../../domain/repositories/subject_analytics_repository.dart';
import '../models/subject_analytics_model.dart';
import '../models/subject_report_model.dart';
import '../models/subject_utilization_model.dart';

class SubjectAnalyticsRepositoryImpl implements ISubjectAnalyticsRepository {
  final ApiClient _apiClient;

  SubjectAnalyticsRepositoryImpl(this._apiClient);

  @override
  Future<Either<Failure, SubjectAnalyticsEntity>> calculateSubjectAnalytics({
    required String subjectId,
    required String classId,
    required String teacherId,
    required DateTime date,
  }) async {
    try {
      Logger.info(
          'Calculating subject analytics for subject: $subjectId, class: $classId, teacher: $teacherId, date: $date');

      final dateStr = date.toIso8601String().split('T')[0];
      final response = await _apiClient.post(
        ApiConfig.subjectAnalyticsCalculate,
        data: {
          'subject_id': subjectId,
          'class_id': classId,
          'teacher_id': teacherId,
          'date': dateStr,
        },
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
        final responseData = response.data;
        final analyticsData =
            responseData['analytics'] ?? responseData['data'] ?? responseData;
        final analytics =
            SubjectAnalyticsModel.fromJson(analyticsData).toDomain();
        Logger.info('Subject analytics calculated successfully');
        return right(analytics);
      } else {
        final errorMessage =
            response.data['message'] ?? 'Failed to calculate subject analytics';
        final errorCode = response.data['code'] ?? 'calculation_failed';
        Logger.warning('Failed to calculate subject analytics: $errorMessage');
        return left(Failure(message: errorMessage, code: errorCode));
      }
    } on DioException catch (e) {
      return _handleDioError(e, 'calculate subject analytics');
    } catch (e) {
      Logger.error('Error in calculateSubjectAnalytics: $e', error: e);
      debugPrint('Error in calculateSubjectAnalytics: $e');
      return left(Failure(
        message: 'Failed to calculate subject analytics',
        code: 'server_error',
      ));
    }
  }

  @override
  Future<Either<Failure, List<SubjectAnalyticsEntity>>>
      getSubjectAnalyticsByDateRange({
    required String subjectId,
    required DateTime startDate,
    required DateTime endDate,
    int? limit,
    int? offset,
  }) async {
    try {
      Logger.info(
          'Getting subject analytics for subject: $subjectId, date range: $startDate to $endDate');

      final queryParams = <String, dynamic>{
        'subject_id': subjectId,
        'start_date': startDate.toIso8601String().split('T')[0],
        'end_date': endDate.toIso8601String().split('T')[0],
      };

      if (limit != null) queryParams['limit'] = limit;
      if (offset != null) queryParams['offset'] = offset;

      final response = await _apiClient.get(
        ApiConfig.subjectAnalyticsByDateRange,
        queryParameters: queryParams,
      );

      if (response.statusCode == 200) {
        final responseData = response.data;
        final analyticsList =
            responseData['analytics'] ?? responseData['data'] ?? [];
        final analytics = (analyticsList as List)
            .map((json) => SubjectAnalyticsModel.fromJson(json).toDomain())
            .toList();

        Logger.info(
            'Successfully fetched ${analytics.length} analytics records');
        return right(analytics);
      } else {
        final errorMessage =
            response.data['message'] ?? 'Failed to get subject analytics';
        final errorCode = response.data['code'] ?? 'fetch_failed';
        return left(Failure(message: errorMessage, code: errorCode));
      }
    } on DioException catch (e) {
      return _handleDioError(e, 'get subject analytics by date range');
    } catch (e) {
      Logger.error('Error in getSubjectAnalyticsByDateRange: $e', error: e);
      debugPrint('Error in getSubjectAnalyticsByDateRange: $e');
      return left(Failure(
        message: 'Failed to get subject analytics',
        code: 'server_error',
      ));
    }
  }

  @override
  Future<Either<Failure, List<SubjectAnalyticsEntity>>>
      getSubjectAnalyticsByClass({
    required String classId,
    required DateTime startDate,
    required DateTime endDate,
    int? limit,
    int? offset,
  }) async {
    try {
      Logger.info(
          'Getting subject analytics for class: $classId, date range: $startDate to $endDate');

      final queryParams = <String, dynamic>{
        'class_id': classId,
        'start_date': startDate.toIso8601String().split('T')[0],
        'end_date': endDate.toIso8601String().split('T')[0],
      };

      if (limit != null) queryParams['limit'] = limit;
      if (offset != null) queryParams['offset'] = offset;

      final response = await _apiClient.get(
        ApiConfig.subjectAnalyticsByClass,
        queryParameters: queryParams,
      );

      if (response.statusCode == 200) {
        final responseData = response.data;
        final analyticsList =
            responseData['analytics'] ?? responseData['data'] ?? [];
        final analytics = (analyticsList as List)
            .map((json) => SubjectAnalyticsModel.fromJson(json).toDomain())
            .toList();

        Logger.info(
            'Successfully fetched ${analytics.length} analytics records');
        return right(analytics);
      } else {
        final errorMessage = response.data['message'] ??
            'Failed to get subject analytics by class';
        final errorCode = response.data['code'] ?? 'fetch_failed';
        return left(Failure(message: errorMessage, code: errorCode));
      }
    } on DioException catch (e) {
      return _handleDioError(e, 'get subject analytics by class');
    } catch (e) {
      Logger.error('Error in getSubjectAnalyticsByClass: $e', error: e);
      debugPrint('Error in getSubjectAnalyticsByClass: $e');
      return left(Failure(
        message: 'Failed to get subject analytics by class',
        code: 'server_error',
      ));
    }
  }

  @override
  Future<Either<Failure, List<SubjectAnalyticsEntity>>>
      getSubjectAnalyticsByTeacher({
    required String teacherId,
    required DateTime startDate,
    required DateTime endDate,
    int? limit,
    int? offset,
  }) async {
    try {
      Logger.info(
          'Getting subject analytics for teacher: $teacherId, date range: $startDate to $endDate');

      final queryParams = <String, dynamic>{
        'teacher_id': teacherId,
        'start_date': startDate.toIso8601String().split('T')[0],
        'end_date': endDate.toIso8601String().split('T')[0],
      };

      if (limit != null) queryParams['limit'] = limit;
      if (offset != null) queryParams['offset'] = offset;

      final response = await _apiClient.get(
        ApiConfig.subjectAnalyticsByTeacher,
        queryParameters: queryParams,
      );

      if (response.statusCode == 200) {
        final responseData = response.data;
        final analyticsList =
            responseData['analytics'] ?? responseData['data'] ?? [];
        final analytics = (analyticsList as List)
            .map((json) => SubjectAnalyticsModel.fromJson(json).toDomain())
            .toList();

        Logger.info(
            'Successfully fetched ${analytics.length} analytics records');
        return right(analytics);
      } else {
        final errorMessage = response.data['message'] ??
            'Failed to get subject analytics by teacher';
        final errorCode = response.data['code'] ?? 'fetch_failed';
        return left(Failure(message: errorMessage, code: errorCode));
      }
    } on DioException catch (e) {
      return _handleDioError(e, 'get subject analytics by teacher');
    } catch (e) {
      Logger.error('Error in getSubjectAnalyticsByTeacher: $e', error: e);
      debugPrint('Error in getSubjectAnalyticsByTeacher: $e');
      return left(Failure(
        message: 'Failed to get subject analytics by teacher',
        code: 'server_error',
      ));
    }
  }

  @override
  Future<Either<Failure, Map<String, dynamic>>> getSubjectDashboardStats({
    required String subjectId,
    DateTime? startDate,
    DateTime? endDate,
  }) async {
    try {
      Logger.info(
          'Getting subject dashboard stats for subject: $subjectId, date range: ${startDate ?? 'all'} to ${endDate ?? 'all'}');

      final queryParams = <String, dynamic>{
        'subject_id': subjectId,
      };

      if (startDate != null) {
        queryParams['start_date'] = startDate.toIso8601String().split('T')[0];
      }
      if (endDate != null) {
        queryParams['end_date'] = endDate.toIso8601String().split('T')[0];
      }

      final response = await _apiClient.get(
        ApiConfig.subjectAnalyticsDashboardStats,
        queryParameters: queryParams,
      );

      if (response.statusCode == 200) {
        final responseData = response.data;
        final stats = responseData['stats'] ?? responseData['data'] ?? {};
        Logger.info('Successfully fetched subject dashboard stats');
        return right(Map<String, dynamic>.from(stats));
      } else {
        final errorMessage =
            response.data['message'] ?? 'Failed to get subject dashboard stats';
        final errorCode = response.data['code'] ?? 'fetch_failed';
        return left(Failure(message: errorMessage, code: errorCode));
      }
    } on DioException catch (e) {
      return _handleDioError(e, 'get subject dashboard stats');
    } catch (e) {
      Logger.error('Error in getSubjectDashboardStats: $e', error: e);
      debugPrint('Error in getSubjectDashboardStats: $e');
      return left(Failure(
        message: 'Failed to get subject dashboard stats',
        code: 'server_error',
      ));
    }
  }

  @override
  Future<Either<Failure, Map<String, dynamic>>> getSubjectPerformanceMetrics({
    required String subjectId,
    DateTime? startDate,
    DateTime? endDate,
  }) async {
    try {
      Logger.info(
          'Getting subject performance metrics for subject: $subjectId, date range: ${startDate ?? 'all'} to ${endDate ?? 'all'}');

      final queryParams = <String, dynamic>{
        'subject_id': subjectId,
      };

      if (startDate != null) {
        queryParams['start_date'] = startDate.toIso8601String().split('T')[0];
      }
      if (endDate != null) {
        queryParams['end_date'] = endDate.toIso8601String().split('T')[0];
      }

      final response = await _apiClient.get(
        ApiConfig.subjectAnalyticsPerformanceMetrics,
        queryParameters: queryParams,
      );

      if (response.statusCode == 200) {
        final responseData = response.data;
        final metrics = responseData['metrics'] ?? responseData['data'] ?? {};
        Logger.info('Successfully fetched subject performance metrics');
        return right(Map<String, dynamic>.from(metrics));
      } else {
        final errorMessage = response.data['message'] ??
            'Failed to get subject performance metrics';
        final errorCode = response.data['code'] ?? 'fetch_failed';
        return left(Failure(message: errorMessage, code: errorCode));
      }
    } on DioException catch (e) {
      return _handleDioError(e, 'get subject performance metrics');
    } catch (e) {
      Logger.error('Error in getSubjectPerformanceMetrics: $e', error: e);
      debugPrint('Error in getSubjectPerformanceMetrics: $e');
      return left(Failure(
        message: 'Failed to get subject performance metrics',
        code: 'server_error',
      ));
    }
  }

  @override
  Future<Either<Failure, SubjectReportEntity>> generateSubjectReport({
    required String title,
    required String description,
    required String reportType,
    required String generatedBy,
    required Map<String, dynamic> filters,
  }) async {
    try {
      Logger.info(
          'Generating subject report: $title, type: $reportType, generated by: $generatedBy');

      final response = await _apiClient.post(
        ApiConfig.subjectReportsGenerate,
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
        final report = SubjectReportModel.fromJson(reportData).toDomain();
        Logger.info('Successfully generated subject report');
        return right(report);
      } else {
        final errorMessage =
            response.data['message'] ?? 'Failed to generate subject report';
        final errorCode = response.data['code'] ?? 'generation_failed';
        return left(Failure(message: errorMessage, code: errorCode));
      }
    } on DioException catch (e) {
      return _handleDioError(e, 'generate subject report');
    } catch (e) {
      Logger.error('Error in generateSubjectReport: $e', error: e);
      debugPrint('Error in generateSubjectReport: $e');
      return left(Failure(
        message: 'Failed to generate subject report',
        code: 'server_error',
      ));
    }
  }

  @override
  Future<Either<Failure, List<SubjectReportEntity>>> getSubjectReportsByUser({
    required String userId,
    String? reportType,
    DateTime? startDate,
    DateTime? endDate,
    int? limit,
    int? offset,
  }) async {
    try {
      Logger.info(
          'Getting subject reports for user: $userId, type: $reportType, date range: ${startDate ?? 'all'} to ${endDate ?? 'all'}');

      final queryParams = <String, dynamic>{
        'user_id': userId,
      };

      if (reportType != null) queryParams['report_type'] = reportType;
      if (startDate != null)
        queryParams['start_date'] = startDate.toIso8601String();
      if (endDate != null) queryParams['end_date'] = endDate.toIso8601String();
      if (limit != null) queryParams['limit'] = limit;
      if (offset != null) queryParams['offset'] = offset;

      final response = await _apiClient.get(
        ApiConfig.subjectReportsByUser,
        queryParameters: queryParams,
      );

      if (response.statusCode == 200) {
        final responseData = response.data;
        final reportsList =
            responseData['reports'] ?? responseData['data'] ?? [];
        final reports = (reportsList as List)
            .map((json) => SubjectReportModel.fromJson(json).toDomain())
            .toList();

        Logger.info('Successfully fetched ${reports.length} subject reports');
        return right(reports);
      } else {
        final errorMessage =
            response.data['message'] ?? 'Failed to get subject reports';
        final errorCode = response.data['code'] ?? 'fetch_failed';
        return left(Failure(message: errorMessage, code: errorCode));
      }
    } on DioException catch (e) {
      return _handleDioError(e, 'get subject reports by user');
    } catch (e) {
      Logger.error('Error in getSubjectReportsByUser: $e', error: e);
      debugPrint('Error in getSubjectReportsByUser: $e');
      return left(Failure(
        message: 'Failed to get subject reports',
        code: 'server_error',
      ));
    }
  }

  @override
  Future<Either<Failure, SubjectReportEntity>> getSubjectReportById(
      String reportId) async {
    try {
      Logger.info('Getting subject report by id: $reportId');

      final response = await _apiClient.get(
        ApiConfig.subjectReportById(reportId),
      );

      if (response.statusCode == 200) {
        final responseData = response.data;
        final reportData =
            responseData['report'] ?? responseData['data'] ?? responseData;
        final report = SubjectReportModel.fromJson(reportData).toDomain();
        Logger.info('Successfully fetched subject report: $reportId');
        return right(report);
      } else {
        final errorMessage =
            response.data['message'] ?? 'Subject report not found';
        final errorCode = response.data['code'] ?? 'not_found';
        return left(Failure(message: errorMessage, code: errorCode));
      }
    } on DioException catch (e) {
      return _handleDioError(e, 'get subject report by id');
    } catch (e) {
      Logger.error('Error in getSubjectReportById: $e', error: e);
      debugPrint('Error in getSubjectReportById: $e');
      return left(Failure(
        message: 'Failed to get subject report',
        code: 'server_error',
      ));
    }
  }

  @override
  Future<Either<Failure, Unit>> deleteSubjectReport(String reportId) async {
    try {
      Logger.info('Deleting subject report: $reportId');

      final response = await _apiClient.delete(
        ApiConfig.subjectReportById(reportId),
      );

      if (response.statusCode == 200 || response.statusCode == 204) {
        Logger.info('Successfully deleted subject report: $reportId');
        return right(unit);
      } else {
        final errorMessage =
            response.data['message'] ?? 'Subject report not found';
        final errorCode = response.data['code'] ?? 'not_found';
        return left(Failure(message: errorMessage, code: errorCode));
      }
    } on DioException catch (e) {
      return _handleDioError(e, 'delete subject report');
    } catch (e) {
      Logger.error('Error in deleteSubjectReport: $e', error: e);
      debugPrint('Error in deleteSubjectReport: $e');
      return left(Failure(
        message: 'Failed to delete subject report',
        code: 'server_error',
      ));
    }
  }

  @override
  Future<Either<Failure, SubjectUtilizationEntity>>
      calculateSubjectUtilization({
    required String subjectId,
    required String classId,
    required String dayOfWeek,
    required String timeSlot,
    required DateTime date,
  }) async {
    try {
      Logger.info(
          'Calculating subject utilization for subject: $subjectId, class: $classId, day: $dayOfWeek, time: $timeSlot, date: $date');

      final dateStr = date.toIso8601String().split('T')[0];
      final response = await _apiClient.post(
        ApiConfig.subjectUtilizationCalculate,
        data: {
          'subject_id': subjectId,
          'class_id': classId,
          'day_of_week': dayOfWeek.toLowerCase(),
          'time_slot': timeSlot,
          'date': dateStr,
        },
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
        final responseData = response.data;
        final utilizationData =
            responseData['utilization'] ?? responseData['data'] ?? responseData;
        final utilization =
            SubjectUtilizationModel.fromJson(utilizationData).toDomain();
        Logger.info('Subject utilization calculated successfully');
        return right(utilization);
      } else {
        final errorMessage = response.data['message'] ??
            'Failed to calculate subject utilization';
        final errorCode = response.data['code'] ?? 'calculation_failed';
        return left(Failure(message: errorMessage, code: errorCode));
      }
    } on DioException catch (e) {
      return _handleDioError(e, 'calculate subject utilization');
    } catch (e) {
      Logger.error('Error in calculateSubjectUtilization: $e', error: e);
      debugPrint('Error in calculateSubjectUtilization: $e');
      return left(Failure(
        message: 'Failed to calculate subject utilization',
        code: 'server_error',
      ));
    }
  }

  @override
  Future<Either<Failure, List<SubjectUtilizationEntity>>>
      getSubjectUtilizationByDateRange({
    required String subjectId,
    required DateTime startDate,
    required DateTime endDate,
    int? limit,
    int? offset,
  }) async {
    try {
      Logger.info(
          'Getting subject utilization for subject: $subjectId, date range: $startDate to $endDate');

      final queryParams = <String, dynamic>{
        'subject_id': subjectId,
        'start_date': startDate.toIso8601String().split('T')[0],
        'end_date': endDate.toIso8601String().split('T')[0],
      };

      if (limit != null) queryParams['limit'] = limit;
      if (offset != null) queryParams['offset'] = offset;

      final response = await _apiClient.get(
        ApiConfig.subjectUtilizationByDateRange,
        queryParameters: queryParams,
      );

      if (response.statusCode == 200) {
        final responseData = response.data;
        final utilizationsList =
            responseData['utilizations'] ?? responseData['data'] ?? [];
        final utilizations = (utilizationsList as List)
            .map((json) => SubjectUtilizationModel.fromJson(json).toDomain())
            .toList();

        Logger.info(
            'Successfully fetched ${utilizations.length} utilization records');
        return right(utilizations);
      } else {
        final errorMessage =
            response.data['message'] ?? 'Failed to get subject utilization';
        final errorCode = response.data['code'] ?? 'fetch_failed';
        return left(Failure(message: errorMessage, code: errorCode));
      }
    } on DioException catch (e) {
      return _handleDioError(e, 'get subject utilization by date range');
    } catch (e) {
      Logger.error('Error in getSubjectUtilizationByDateRange: $e', error: e);
      debugPrint('Error in getSubjectUtilizationByDateRange: $e');
      return left(Failure(
        message: 'Failed to get subject utilization',
        code: 'server_error',
      ));
    }
  }

  @override
  Future<Either<Failure, List<SubjectUtilizationEntity>>>
      getSubjectUtilizationByClass({
    required String classId,
    required DateTime startDate,
    required DateTime endDate,
    int? limit,
    int? offset,
  }) async {
    try {
      Logger.info(
          'Getting subject utilization for class: $classId, date range: $startDate to $endDate');

      final queryParams = <String, dynamic>{
        'class_id': classId,
        'start_date': startDate.toIso8601String().split('T')[0],
        'end_date': endDate.toIso8601String().split('T')[0],
      };

      if (limit != null) queryParams['limit'] = limit;
      if (offset != null) queryParams['offset'] = offset;

      final response = await _apiClient.get(
        ApiConfig.subjectUtilizationByClass,
        queryParameters: queryParams,
      );

      if (response.statusCode == 200) {
        final responseData = response.data;
        final utilizationsList =
            responseData['utilizations'] ?? responseData['data'] ?? [];
        final utilizations = (utilizationsList as List)
            .map((json) => SubjectUtilizationModel.fromJson(json).toDomain())
            .toList();

        Logger.info(
            'Successfully fetched ${utilizations.length} utilization records');
        return right(utilizations);
      } else {
        final errorMessage = response.data['message'] ??
            'Failed to get subject utilization by class';
        final errorCode = response.data['code'] ?? 'fetch_failed';
        return left(Failure(message: errorMessage, code: errorCode));
      }
    } on DioException catch (e) {
      return _handleDioError(e, 'get subject utilization by class');
    } catch (e) {
      Logger.error('Error in getSubjectUtilizationByClass: $e', error: e);
      debugPrint('Error in getSubjectUtilizationByClass: $e');
      return left(Failure(
        message: 'Failed to get subject utilization by class',
        code: 'server_error',
      ));
    }
  }

  @override
  Future<Either<Failure, Map<String, dynamic>>> getSubjectUtilizationStats({
    required String subjectId,
    DateTime? startDate,
    DateTime? endDate,
  }) async {
    try {
      Logger.info(
          'Getting subject utilization stats for subject: $subjectId, date range: ${startDate ?? 'all'} to ${endDate ?? 'all'}');

      final queryParams = <String, dynamic>{
        'subject_id': subjectId,
      };

      if (startDate != null) {
        queryParams['start_date'] = startDate.toIso8601String().split('T')[0];
      }
      if (endDate != null) {
        queryParams['end_date'] = endDate.toIso8601String().split('T')[0];
      }

      final response = await _apiClient.get(
        ApiConfig.subjectUtilizationStats,
        queryParameters: queryParams,
      );

      if (response.statusCode == 200) {
        final responseData = response.data;
        final stats = responseData['stats'] ?? responseData['data'] ?? {};
        Logger.info('Successfully fetched subject utilization stats');
        return right(Map<String, dynamic>.from(stats));
      } else {
        final errorMessage = response.data['message'] ??
            'Failed to get subject utilization stats';
        final errorCode = response.data['code'] ?? 'fetch_failed';
        return left(Failure(message: errorMessage, code: errorCode));
      }
    } on DioException catch (e) {
      return _handleDioError(e, 'get subject utilization stats');
    } catch (e) {
      Logger.error('Error in getSubjectUtilizationStats: $e', error: e);
      debugPrint('Error in getSubjectUtilizationStats: $e');
      return left(Failure(
        message: 'Failed to get subject utilization stats',
        code: 'server_error',
      ));
    }
  }

  @override
  Future<Either<Failure, List<SubjectAnalyticsEntity>>>
      processBatchSubjectAnalytics({
    required List<String> subjectIds,
    required List<String> classIds,
    required DateTime startDate,
    required DateTime endDate,
  }) async {
    try {
      Logger.info(
          'Processing batch subject analytics for ${subjectIds.length} subjects and ${classIds.length} classes');

      final response = await _apiClient.post(
        ApiConfig.subjectAnalyticsBatch,
        data: {
          'subject_ids': subjectIds,
          'class_ids': classIds,
          'start_date': startDate.toIso8601String().split('T')[0],
          'end_date': endDate.toIso8601String().split('T')[0],
        },
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
        final responseData = response.data;
        final analyticsList =
            responseData['analytics'] ?? responseData['data'] ?? [];
        final analytics = (analyticsList as List)
            .map((json) => SubjectAnalyticsModel.fromJson(json).toDomain())
            .toList();

        Logger.info(
            'Successfully processed ${analytics.length} analytics records');
        return right(analytics);
      } else {
        final errorMessage = response.data['message'] ??
            'Failed to process batch subject analytics';
        final errorCode = response.data['code'] ?? 'batch_processing_failed';
        return left(Failure(message: errorMessage, code: errorCode));
      }
    } on DioException catch (e) {
      return _handleDioError(e, 'process batch subject analytics');
    } catch (e) {
      Logger.error('Error in processBatchSubjectAnalytics: $e', error: e);
      debugPrint('Error in processBatchSubjectAnalytics: $e');
      return left(Failure(
        message: 'Failed to process batch subject analytics',
        code: 'server_error',
      ));
    }
  }

  @override
  Future<Either<Failure, Map<String, dynamic>>> exportSubjectAnalyticsData({
    required String subjectId,
    required String format,
    DateTime? startDate,
    DateTime? endDate,
  }) async {
    try {
      Logger.info(
          'Exporting subject analytics data for subject: $subjectId, format: $format');

      final queryParams = <String, dynamic>{
        'subject_id': subjectId,
        'format': format,
      };

      if (startDate != null) {
        queryParams['start_date'] = startDate.toIso8601String().split('T')[0];
      }
      if (endDate != null) {
        queryParams['end_date'] = endDate.toIso8601String().split('T')[0];
      }

      final response = await _apiClient.get(
        ApiConfig.subjectAnalyticsExport,
        queryParameters: queryParams,
      );

      if (response.statusCode == 200) {
        final responseData = response.data;
        final exportData =
            responseData['export'] ?? responseData['data'] ?? responseData;
        Logger.info('Successfully exported subject analytics data');
        return right(Map<String, dynamic>.from(exportData));
      } else {
        final errorMessage = response.data['message'] ??
            'Failed to export subject analytics data';
        final errorCode = response.data['code'] ?? 'export_failed';
        return left(Failure(message: errorMessage, code: errorCode));
      }
    } on DioException catch (e) {
      return _handleDioError(e, 'export subject analytics data');
    } catch (e) {
      Logger.error('Error in exportSubjectAnalyticsData: $e', error: e);
      debugPrint('Error in exportSubjectAnalyticsData: $e');
      return left(Failure(
        message: 'Failed to export subject analytics data',
        code: 'server_error',
      ));
    }
  }

  @override
  Future<Either<Failure, Unit>> startRealTimeSubjectAnalyticsUpdates() async {
    try {
      // Real-time updates would typically be handled via WebSocket or similar
      // For now, this is a placeholder that returns success
      Logger.info('Real-time subject analytics updates started');
      return right(unit);
    } catch (e) {
      Logger.error('Error in startRealTimeSubjectAnalyticsUpdates: $e',
          error: e);
      debugPrint('Error in startRealTimeSubjectAnalyticsUpdates: $e');
      return left(Failure(
        message: 'Failed to start real-time updates',
        code: 'server_error',
      ));
    }
  }

  @override
  Future<Either<Failure, Unit>> stopRealTimeSubjectAnalyticsUpdates() async {
    try {
      // Real-time updates would typically be handled via WebSocket or similar
      // For now, this is a placeholder that returns success
      Logger.info('Real-time subject analytics updates stopped');
      return right(unit);
    } catch (e) {
      Logger.error('Error in stopRealTimeSubjectAnalyticsUpdates: $e',
          error: e);
      debugPrint('Error in stopRealTimeSubjectAnalyticsUpdates: $e');
      return left(Failure(
        message: 'Failed to stop real-time updates',
        code: 'server_error',
      ));
    }
  }

  // Helper method to handle DioException errors
  Either<Failure, T> _handleDioError<T>(DioException e, String operation) {
    Logger.error('DioException in $operation: ${e.message}', error: e);

    if (e.response != null) {
      final statusCode = e.response!.statusCode;
      final responseData = e.response!.data;

      final errorMessage = responseData is Map<String, dynamic>
          ? (responseData['message'] ?? _getDefaultErrorMessage(statusCode))
          : _getDefaultErrorMessage(statusCode);

      final errorCode = responseData is Map<String, dynamic>
          ? (responseData['code'] ?? _getDefaultErrorCode(statusCode))
          : _getDefaultErrorCode(statusCode);

      return left(Failure(message: errorMessage, code: errorCode));
    } else {
      // Network error or timeout
      final errorMessage = e.type == DioExceptionType.connectionTimeout ||
              e.type == DioExceptionType.receiveTimeout
          ? 'Request timeout. Please check your connection.'
          : 'Network error. Please check your connection.';
      return left(Failure(message: errorMessage, code: 'network_error'));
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
