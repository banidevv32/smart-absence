import 'package:get/get.dart';
import '../../../core/utils/response_wrapper.dart';
import '../../../domain/entities/subject_analytics_entity.dart';
import '../../../domain/entities/subject_report_entity.dart';
import '../../../domain/entities/subject_utilization_entity.dart';
import '../../../domain/failures/failure.dart';
import '../../../domain/repositories/subject_analytics_repository.dart';

class SubjectAnalyticsController extends GetxController {
  final ISubjectAnalyticsRepository _subjectAnalyticsRepository;

  SubjectAnalyticsController(this._subjectAnalyticsRepository);

  // Observable variables
  final RxBool _isLoading = false.obs;
  final RxString _errorMessage = ''.obs;
  final RxList<SubjectAnalyticsEntity> _analytics =
      <SubjectAnalyticsEntity>[].obs;
  final RxList<SubjectReportEntity> _reports = <SubjectReportEntity>[].obs;
  final RxList<SubjectUtilizationEntity> _utilizations =
      <SubjectUtilizationEntity>[].obs;
  final RxMap<String, dynamic> _dashboardStats = <String, dynamic>{}.obs;
  final RxMap<String, dynamic> _performanceMetrics = <String, dynamic>{}.obs;
  final RxMap<String, dynamic> _utilizationStats = <String, dynamic>{}.obs;

  // Getters
  bool get isLoading => _isLoading.value;
  String get errorMessage => _errorMessage.value;
  List<SubjectAnalyticsEntity> get analytics => _analytics;
  List<SubjectReportEntity> get reports => _reports;
  List<SubjectUtilizationEntity> get utilizations => _utilizations;
  Map<String, dynamic> get dashboardStats => _dashboardStats;
  Map<String, dynamic> get performanceMetrics => _performanceMetrics;
  Map<String, dynamic> get utilizationStats => _utilizationStats;

  // Analytics Operations
  Future<ResponseWrapper<SubjectAnalyticsEntity>> calculateSubjectAnalytics({
    required String subjectId,
    required String classId,
    required String teacherId,
    required DateTime date,
  }) async {
    try {
      _isLoading.value = true;
      _errorMessage.value = '';

      final result =
          await _subjectAnalyticsRepository.calculateSubjectAnalytics(
        subjectId: subjectId,
        classId: classId,
        teacherId: teacherId,
        date: date,
      );

      return result.fold(
        (failure) => ResponseWrapper.failure(failure: failure),
        (analytics) => ResponseWrapper.success(data: analytics),
      );
    } catch (e) {
      final failure = Failure(
          message: 'Failed to calculate subject analytics: $e',
          code: 'CALCULATION_ERROR');
      return ResponseWrapper.failure(failure: failure);
    } finally {
      _isLoading.value = false;
    }
  }

  Future<ResponseWrapper<List<SubjectAnalyticsEntity>>>
      getSubjectAnalyticsByDateRange({
    required String subjectId,
    required DateTime startDate,
    required DateTime endDate,
    int? limit,
    int? offset,
  }) async {
    try {
      _isLoading.value = true;
      _errorMessage.value = '';

      final result =
          await _subjectAnalyticsRepository.getSubjectAnalyticsByDateRange(
        subjectId: subjectId,
        startDate: startDate,
        endDate: endDate,
        limit: limit,
        offset: offset,
      );

      return result.fold(
        (failure) => ResponseWrapper.failure(failure: failure),
        (analytics) {
          _analytics.value = analytics;
          return ResponseWrapper.success(data: analytics);
        },
      );
    } catch (e) {
      final failure = Failure(
          message: 'Failed to get subject analytics: $e', code: 'FETCH_ERROR');
      return ResponseWrapper.failure(failure: failure);
    } finally {
      _isLoading.value = false;
    }
  }

  Future<ResponseWrapper<List<SubjectAnalyticsEntity>>>
      getSubjectAnalyticsByClass({
    required String classId,
    required DateTime startDate,
    required DateTime endDate,
    int? limit,
    int? offset,
  }) async {
    try {
      _isLoading.value = true;
      _errorMessage.value = '';

      final result =
          await _subjectAnalyticsRepository.getSubjectAnalyticsByClass(
        classId: classId,
        startDate: startDate,
        endDate: endDate,
        limit: limit,
        offset: offset,
      );

      return result.fold(
        (failure) => ResponseWrapper.failure(failure: failure),
        (analytics) {
          _analytics.value = analytics;
          return ResponseWrapper.success(data: analytics);
        },
      );
    } catch (e) {
      final failure = Failure(
          message: 'Failed to get subject analytics by class: $e',
          code: 'FETCH_ERROR');
      return ResponseWrapper.failure(failure: failure);
    } finally {
      _isLoading.value = false;
    }
  }

  Future<ResponseWrapper<List<SubjectAnalyticsEntity>>>
      getSubjectAnalyticsByTeacher({
    required String teacherId,
    required DateTime startDate,
    required DateTime endDate,
    int? limit,
    int? offset,
  }) async {
    try {
      _isLoading.value = true;
      _errorMessage.value = '';

      final result =
          await _subjectAnalyticsRepository.getSubjectAnalyticsByTeacher(
        teacherId: teacherId,
        startDate: startDate,
        endDate: endDate,
        limit: limit,
        offset: offset,
      );

      return result.fold(
        (failure) => ResponseWrapper.failure(failure: failure),
        (analytics) {
          _analytics.value = analytics;
          return ResponseWrapper.success(data: analytics);
        },
      );
    } catch (e) {
      final failure = Failure(
          message: 'Failed to get subject analytics by teacher: $e',
          code: 'FETCH_ERROR');
      return ResponseWrapper.failure(failure: failure);
    } finally {
      _isLoading.value = false;
    }
  }

  Future<ResponseWrapper<Map<String, dynamic>>> getSubjectDashboardStats({
    required String subjectId,
    DateTime? startDate,
    DateTime? endDate,
  }) async {
    try {
      _isLoading.value = true;
      _errorMessage.value = '';

      final result = await _subjectAnalyticsRepository.getSubjectDashboardStats(
        subjectId: subjectId,
        startDate: startDate,
        endDate: endDate,
      );

      return result.fold(
        (failure) => ResponseWrapper.failure(failure: failure),
        (stats) {
          _dashboardStats.value = stats;
          return ResponseWrapper.success(data: stats);
        },
      );
    } catch (e) {
      final failure = Failure(
          message: 'Failed to get subject dashboard stats: $e',
          code: 'FETCH_ERROR');
      return ResponseWrapper.failure(failure: failure);
    } finally {
      _isLoading.value = false;
    }
  }

  Future<ResponseWrapper<Map<String, dynamic>>> getSubjectPerformanceMetrics({
    required String subjectId,
    DateTime? startDate,
    DateTime? endDate,
  }) async {
    try {
      _isLoading.value = true;
      _errorMessage.value = '';

      final result =
          await _subjectAnalyticsRepository.getSubjectPerformanceMetrics(
        subjectId: subjectId,
        startDate: startDate,
        endDate: endDate,
      );

      return result.fold(
        (failure) => ResponseWrapper.failure(failure: failure),
        (metrics) {
          _performanceMetrics.value = metrics;
          return ResponseWrapper.success(data: metrics);
        },
      );
    } catch (e) {
      final failure = Failure(
          message: 'Failed to get subject performance metrics: $e',
          code: 'FETCH_ERROR');
      return ResponseWrapper.failure(failure: failure);
    } finally {
      _isLoading.value = false;
    }
  }

  // Report Operations
  Future<ResponseWrapper<SubjectReportEntity>> generateSubjectReport({
    required String title,
    required String description,
    required String reportType,
    required String generatedBy,
    required Map<String, dynamic> filters,
  }) async {
    try {
      _isLoading.value = true;
      _errorMessage.value = '';

      final result = await _subjectAnalyticsRepository.generateSubjectReport(
        title: title,
        description: description,
        reportType: reportType,
        generatedBy: generatedBy,
        filters: filters,
      );

      return result.fold(
        (failure) => ResponseWrapper.failure(failure: failure),
        (report) {
          _reports.insert(0, report);
          return ResponseWrapper.success(data: report);
        },
      );
    } catch (e) {
      final failure = Failure(
          message: 'Failed to generate subject report: $e',
          code: 'GENERATION_ERROR');
      return ResponseWrapper.failure(failure: failure);
    } finally {
      _isLoading.value = false;
    }
  }

  Future<ResponseWrapper<List<SubjectReportEntity>>> getSubjectReportsByUser({
    required String userId,
    String? reportType,
    DateTime? startDate,
    DateTime? endDate,
    int? limit,
    int? offset,
  }) async {
    try {
      _isLoading.value = true;
      _errorMessage.value = '';

      final result = await _subjectAnalyticsRepository.getSubjectReportsByUser(
        userId: userId,
        reportType: reportType,
        startDate: startDate,
        endDate: endDate,
        limit: limit,
        offset: offset,
      );

      return result.fold(
        (failure) => ResponseWrapper.failure(failure: failure),
        (reports) {
          _reports.value = reports;
          return ResponseWrapper.success(data: reports);
        },
      );
    } catch (e) {
      final failure = Failure(
          message: 'Failed to get subject reports: $e', code: 'FETCH_ERROR');
      return ResponseWrapper.failure(failure: failure);
    } finally {
      _isLoading.value = false;
    }
  }

  Future<ResponseWrapper<SubjectReportEntity>> getSubjectReportById(
      String reportId) async {
    try {
      _isLoading.value = true;
      _errorMessage.value = '';

      final result =
          await _subjectAnalyticsRepository.getSubjectReportById(reportId);

      return result.fold(
        (failure) => ResponseWrapper.failure(failure: failure),
        (report) => ResponseWrapper.success(data: report),
      );
    } catch (e) {
      final failure = Failure(
          message: 'Failed to get subject report: $e', code: 'FETCH_ERROR');
      return ResponseWrapper.failure(failure: failure);
    } finally {
      _isLoading.value = false;
    }
  }

  Future<ResponseWrapper<void>> deleteSubjectReport(String reportId) async {
    try {
      _isLoading.value = true;
      _errorMessage.value = '';

      final result =
          await _subjectAnalyticsRepository.deleteSubjectReport(reportId);

      return result.fold(
        (failure) => ResponseWrapper.failure(failure: failure),
        (_) {
          _reports.removeWhere((report) => report.id == reportId);
          return ResponseWrapper.success(data: null);
        },
      );
    } catch (e) {
      final failure = Failure(
          message: 'Failed to delete subject report: $e', code: 'DELETE_ERROR');
      return ResponseWrapper.failure(failure: failure);
    } finally {
      _isLoading.value = false;
    }
  }

  // Utilization Operations
  Future<ResponseWrapper<SubjectUtilizationEntity>>
      calculateSubjectUtilization({
    required String subjectId,
    required String classId,
    required String dayOfWeek,
    required String timeSlot,
    required DateTime date,
  }) async {
    try {
      _isLoading.value = true;
      _errorMessage.value = '';

      final result =
          await _subjectAnalyticsRepository.calculateSubjectUtilization(
        subjectId: subjectId,
        classId: classId,
        dayOfWeek: dayOfWeek,
        timeSlot: timeSlot,
        date: date,
      );

      return result.fold(
        (failure) => ResponseWrapper.failure(failure: failure),
        (utilization) {
          _utilizations.insert(0, utilization);
          return ResponseWrapper.success(data: utilization);
        },
      );
    } catch (e) {
      final failure = Failure(
          message: 'Failed to calculate subject utilization: $e',
          code: 'CALCULATION_ERROR');
      return ResponseWrapper.failure(failure: failure);
    } finally {
      _isLoading.value = false;
    }
  }

  Future<ResponseWrapper<List<SubjectUtilizationEntity>>>
      getSubjectUtilizationByDateRange({
    required String subjectId,
    required DateTime startDate,
    required DateTime endDate,
    int? limit,
    int? offset,
  }) async {
    try {
      _isLoading.value = true;
      _errorMessage.value = '';

      final result =
          await _subjectAnalyticsRepository.getSubjectUtilizationByDateRange(
        subjectId: subjectId,
        startDate: startDate,
        endDate: endDate,
        limit: limit,
        offset: offset,
      );

      return result.fold(
        (failure) => ResponseWrapper.failure(failure: failure),
        (utilizations) {
          _utilizations.value = utilizations;
          return ResponseWrapper.success(data: utilizations);
        },
      );
    } catch (e) {
      final failure = Failure(
          message: 'Failed to get subject utilization: $e',
          code: 'FETCH_ERROR');
      return ResponseWrapper.failure(failure: failure);
    } finally {
      _isLoading.value = false;
    }
  }

  Future<ResponseWrapper<List<SubjectUtilizationEntity>>>
      getSubjectUtilizationByClass({
    required String classId,
    required DateTime startDate,
    required DateTime endDate,
    int? limit,
    int? offset,
  }) async {
    try {
      _isLoading.value = true;
      _errorMessage.value = '';

      final result =
          await _subjectAnalyticsRepository.getSubjectUtilizationByClass(
        classId: classId,
        startDate: startDate,
        endDate: endDate,
        limit: limit,
        offset: offset,
      );

      return result.fold(
        (failure) => ResponseWrapper.failure(failure: failure),
        (utilizations) {
          _utilizations.value = utilizations;
          return ResponseWrapper.success(data: utilizations);
        },
      );
    } catch (e) {
      final failure = Failure(
          message: 'Failed to get subject utilization by class: $e',
          code: 'FETCH_ERROR');
      return ResponseWrapper.failure(failure: failure);
    } finally {
      _isLoading.value = false;
    }
  }

  Future<ResponseWrapper<Map<String, dynamic>>> getSubjectUtilizationStats({
    required String subjectId,
    DateTime? startDate,
    DateTime? endDate,
  }) async {
    try {
      _isLoading.value = true;
      _errorMessage.value = '';

      final result =
          await _subjectAnalyticsRepository.getSubjectUtilizationStats(
        subjectId: subjectId,
        startDate: startDate,
        endDate: endDate,
      );

      return result.fold(
        (failure) => ResponseWrapper.failure(failure: failure),
        (stats) {
          _utilizationStats.value = stats;
          return ResponseWrapper.success(data: stats);
        },
      );
    } catch (e) {
      final failure = Failure(
          message: 'Failed to get subject utilization stats: $e',
          code: 'FETCH_ERROR');
      return ResponseWrapper.failure(failure: failure);
    } finally {
      _isLoading.value = false;
    }
  }

  // Batch Processing
  Future<ResponseWrapper<List<SubjectAnalyticsEntity>>>
      processBatchSubjectAnalytics({
    required List<String> subjectIds,
    required List<String> classIds,
    required DateTime startDate,
    required DateTime endDate,
  }) async {
    try {
      _isLoading.value = true;
      _errorMessage.value = '';

      final result =
          await _subjectAnalyticsRepository.processBatchSubjectAnalytics(
        subjectIds: subjectIds,
        classIds: classIds,
        startDate: startDate,
        endDate: endDate,
      );

      return result.fold(
        (failure) => ResponseWrapper.failure(failure: failure),
        (analytics) {
          _analytics.value = analytics;
          return ResponseWrapper.success(data: analytics);
        },
      );
    } catch (e) {
      final failure = Failure(
          message: 'Failed to process batch subject analytics: $e',
          code: 'PROCESSING_ERROR');
      return ResponseWrapper.failure(failure: failure);
    } finally {
      _isLoading.value = false;
    }
  }

  Future<ResponseWrapper<Map<String, dynamic>>> exportSubjectAnalyticsData({
    required String subjectId,
    required String format,
    DateTime? startDate,
    DateTime? endDate,
  }) async {
    try {
      _isLoading.value = true;
      _errorMessage.value = '';

      final result =
          await _subjectAnalyticsRepository.exportSubjectAnalyticsData(
        subjectId: subjectId,
        format: format,
        startDate: startDate,
        endDate: endDate,
      );

      return result.fold(
        (failure) => ResponseWrapper.failure(failure: failure),
        (data) => ResponseWrapper.success(data: data),
      );
    } catch (e) {
      final failure = Failure(
          message: 'Failed to export subject analytics data: $e',
          code: 'EXPORT_ERROR');
      return ResponseWrapper.failure(failure: failure);
    } finally {
      _isLoading.value = false;
    }
  }

  // Real-time Updates
  Future<ResponseWrapper<void>> startRealTimeSubjectAnalyticsUpdates() async {
    try {
      _isLoading.value = true;
      _errorMessage.value = '';

      final result = await _subjectAnalyticsRepository
          .startRealTimeSubjectAnalyticsUpdates();

      return result.fold(
        (failure) => ResponseWrapper.failure(failure: failure),
        (_) => ResponseWrapper.success(data: null),
      );
    } catch (e) {
      final failure = Failure(
          message: 'Failed to start real-time updates: $e',
          code: 'REALTIME_ERROR');
      return ResponseWrapper.failure(failure: failure);
    } finally {
      _isLoading.value = false;
    }
  }

  Future<ResponseWrapper<void>> stopRealTimeSubjectAnalyticsUpdates() async {
    try {
      _isLoading.value = true;
      _errorMessage.value = '';

      final result = await _subjectAnalyticsRepository
          .stopRealTimeSubjectAnalyticsUpdates();

      return result.fold(
        (failure) => ResponseWrapper.failure(failure: failure),
        (_) => ResponseWrapper.success(data: null),
      );
    } catch (e) {
      final failure = Failure(
          message: 'Failed to stop real-time updates: $e',
          code: 'REALTIME_ERROR');
      return ResponseWrapper.failure(failure: failure);
    } finally {
      _isLoading.value = false;
    }
  }

  // Utility methods
  void clearError() {
    _errorMessage.value = '';
  }

  void clearData() {
    _analytics.clear();
    _reports.clear();
    _utilizations.clear();
    _dashboardStats.value = {};
    _performanceMetrics.value = {};
    _utilizationStats.value = {};
  }

  void refreshData() {
    clearData();
    clearError();
  }
}
