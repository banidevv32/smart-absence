import 'dart:async';
import 'package:get/get.dart';
import 'package:dartz/dartz.dart';
import 'package:flutter/foundation.dart';
import '../../../domain/entities/schedule_entity.dart';
import '../../../domain/entities/schedule_analytics_entity.dart';
import '../../../domain/entities/schedule_report_entity.dart';
import '../../../domain/entities/schedule_utilization_entity.dart';
import '../../../domain/repositories/schedule_repository.dart';
import '../../../domain/repositories/schedule_analytics_repository.dart';
import '../../../domain/failures/failure.dart';
import '../../../core/utils/schedule_response_wrapper.dart';
import '../models/schedule_model.dart';

class ScheduleController extends GetxController {
  final IScheduleRepository _scheduleRepository;
  final IScheduleAnalyticsRepository _analyticsRepository;

  ScheduleController({
    required IScheduleRepository scheduleRepository,
    required IScheduleAnalyticsRepository analyticsRepository,
  })  : _scheduleRepository = scheduleRepository,
        _analyticsRepository = analyticsRepository;

  final RxList<ScheduleEntity> schedules = <ScheduleEntity>[].obs;
  final RxList<ScheduleAnalyticsEntity> analytics =
      <ScheduleAnalyticsEntity>[].obs;
  final RxList<ScheduleReportEntity> reports = <ScheduleReportEntity>[].obs;
  final RxList<ScheduleUtilizationEntity> utilization =
      <ScheduleUtilizationEntity>[].obs;

  final RxString selectedFilter = 'all'.obs;
  final RxInt totalSchedules = 0.obs;
  final RxInt todaySchedules = 0.obs;
  final RxInt upcomingSchedules = 0.obs;
  final RxBool isLoading = false.obs;
  final RxString errorMessage = ''.obs;

  @override
  void onInit() {
    super.onInit();
    loadSchedules();
    loadAnalytics();
  }

  Future<void> loadSchedules() async {
    isLoading.value = true;
    errorMessage.value = '';

    final result = await _scheduleRepository.getAllSchedules();
    result.fold(
      (failure) {
        errorMessage.value = failure.message;
        Get.snackbar('Error', failure.message);
      },
      (scheduleList) {
        schedules.value = scheduleList;
        updateStats();
      },
    );

    isLoading.value = false;
  }

  Future<void> loadAnalytics() async {
    final result = await _analyticsRepository.getAnalyticsByUser(
      userId: 'current-user-id', // This should come from auth service
      startDate: DateTime.now().subtract(const Duration(days: 30)),
      endDate: DateTime.now(),
    );

    result.fold(
      (failure) {
        debugPrint('Failed to load analytics: ${failure.message}');
      },
      (analyticsList) {
        analytics.value = analyticsList;
      },
    );
  }

  void updateStats() {
    totalSchedules.value = schedules.length;
    todaySchedules.value = schedules.where((s) => s.isToday).length;
    upcomingSchedules.value = schedules.where((s) => s.isCurrentTime).length;
  }

  void setFilter(String filter) {
    selectedFilter.value = filter;
  }

  List<ScheduleEntity> get filteredSchedules {
    switch (selectedFilter.value) {
      case 'today':
        return schedules.where((s) => s.isToday).toList();
      case 'week':
        final now = DateTime.now();
        final weekStart = now.subtract(Duration(days: now.weekday - 1));
        final weekEnd = weekStart.add(const Duration(days: 7));
        return schedules
            .where((s) =>
                s.createdAt.isAfter(weekStart) && s.createdAt.isBefore(weekEnd))
            .toList();
      case 'month':
        final now = DateTime.now();
        return schedules
            .where((s) =>
                s.createdAt.year == now.year && s.createdAt.month == now.month)
            .toList();
      default:
        return schedules;
    }
  }

  // Schedule Management
  Future<void> createSchedule({
    required String subjectId,
    required String teacherId,
    required String classId,
    required String dayOfWeek,
    required String startTime,
    required String endTime,
    required String room,
    required String type,
  }) async {
    isLoading.value = true;

    final result = await _scheduleRepository.createSchedule(
      subjectId: subjectId,
      teacherId: teacherId,
      classId: classId,
      dayOfWeek: dayOfWeek,
      startTime: startTime,
      endTime: endTime,
      room: room,
      type: type,
    );

    result.fold(
      (failure) {
        errorMessage.value = failure.message;
        Get.snackbar('Error', failure.message);
      },
      (schedule) {
        schedules.add(schedule);
        updateStats();
        Get.snackbar('Success', 'Schedule created successfully');
      },
    );

    isLoading.value = false;
  }

  Future<void> updateSchedule({
    required String scheduleId,
    String? subjectId,
    String? teacherId,
    String? classId,
    String? dayOfWeek,
    String? startTime,
    String? endTime,
    String? room,
    String? type,
    bool? isActive,
  }) async {
    isLoading.value = true;

    final result = await _scheduleRepository.updateSchedule(
      scheduleId: scheduleId,
      subjectId: subjectId,
      teacherId: teacherId,
      classId: classId,
      dayOfWeek: dayOfWeek,
      startTime: startTime,
      endTime: endTime,
      room: room,
      type: type,
      isActive: isActive,
    );

    result.fold(
      (failure) {
        errorMessage.value = failure.message;
        Get.snackbar('Error', failure.message);
      },
      (schedule) {
        final index = schedules.indexWhere((s) => s.id == schedule.id);
        if (index != -1) {
          schedules[index] = schedule;
          updateStats();
          Get.snackbar('Success', 'Schedule updated successfully');
        }
      },
    );

    isLoading.value = false;
  }

  Future<void> deleteSchedule(String scheduleId) async {
    isLoading.value = true;

    final result = await _scheduleRepository.deleteSchedule(scheduleId);

    result.fold(
      (failure) {
        errorMessage.value = failure.message;
        Get.snackbar('Error', failure.message);
      },
      (_) {
        schedules.removeWhere((s) => s.id == scheduleId);
        updateStats();
        Get.snackbar('Success', 'Schedule deleted successfully');
      },
    );

    isLoading.value = false;
  }

  // Analytics Methods
  Future<void> loadAnalyticsByClass(String classId) async {
    final result = await _analyticsRepository.getAnalyticsByClass(
      classId: classId,
      startDate: DateTime.now().subtract(const Duration(days: 30)),
      endDate: DateTime.now(),
    );

    result.fold(
      (failure) {
        debugPrint('Failed to load class analytics: ${failure.message}');
      },
      (analyticsList) {
        analytics.value = analyticsList;
      },
    );
  }

  Future<void> generateReport({
    required String title,
    required String description,
    required String reportType,
    required Map<String, dynamic> filters,
  }) async {
    isLoading.value = true;

    final result = await _analyticsRepository.generateReport(
      title: title,
      description: description,
      reportType: reportType,
      generatedBy: 'current-user-id', // This should come from auth service
      filters: filters,
    );

    result.fold(
      (failure) {
        errorMessage.value = failure.message;
        Get.snackbar('Error', failure.message);
      },
      (report) {
        reports.add(report);
        Get.snackbar('Success', 'Report generated successfully');
      },
    );

    isLoading.value = false;
  }

  Future<void> loadUtilizationByRoom(String roomId) async {
    final result = await _analyticsRepository.getUtilizationByRoom(
      roomId: roomId,
      startDate: DateTime.now().subtract(const Duration(days: 7)),
      endDate: DateTime.now(),
    );

    result.fold(
      (failure) {
        debugPrint('Failed to load room utilization: ${failure.message}');
      },
      (utilizationList) {
        utilization.value = utilizationList;
      },
    );
  }

  // Dashboard Methods
  Future<Map<String, dynamic>?> getDashboardStats() async {
    final result = await _analyticsRepository.getDashboardStats(
      userId: 'current-user-id', // This should come from auth service
      startDate: DateTime.now().subtract(const Duration(days: 30)),
      endDate: DateTime.now(),
    );

    return result.fold(
      (failure) {
        debugPrint('Failed to get dashboard stats: ${failure.message}');
        return null;
      },
      (stats) => stats,
    );
  }

  Future<Map<String, dynamic>?> getClassPerformance(String classId) async {
    final result = await _analyticsRepository.getClassPerformance(
      classId: classId,
      startDate: DateTime.now().subtract(const Duration(days: 30)),
      endDate: DateTime.now(),
    );

    return result.fold(
      (failure) {
        debugPrint('Failed to get class performance: ${failure.message}');
        return null;
      },
      (performance) => performance,
    );
  }

  Future<Map<String, dynamic>?> getTeacherWorkload(String teacherId) async {
    final result = await _analyticsRepository.getTeacherWorkload(
      teacherId: teacherId,
      startDate: DateTime.now().subtract(const Duration(days: 30)),
      endDate: DateTime.now(),
    );

    return result.fold(
      (failure) {
        debugPrint('Failed to get teacher workload: ${failure.message}');
        return null;
      },
      (workload) => workload,
    );
  }

  Future<Map<String, dynamic>?> getRoomEfficiency() async {
    final result = await _analyticsRepository.getRoomEfficiency(
      startDate: DateTime.now().subtract(const Duration(days: 30)),
      endDate: DateTime.now(),
    );

    return result.fold(
      (failure) {
        debugPrint('Failed to get room efficiency: ${failure.message}');
        return null;
      },
      (efficiency) => efficiency,
    );
  }

  // Enhanced Analytics Methods with Response Wrapper
  Future<ScheduleResponseWrapper<Map<String, dynamic>>>
      getEnhancedDashboardStats({
    required String userId,
    DateTime? startDate,
    DateTime? endDate,
  }) async {
    try {
      isLoading.value = true;
      errorMessage.value = '';

      final result = await _analyticsRepository.getDashboardStats(
        userId: userId,
        startDate:
            startDate ?? DateTime.now().subtract(const Duration(days: 30)),
        endDate: endDate ?? DateTime.now(),
      );

      return result.fold(
        (failure) {
          errorMessage.value = failure.message;
          return ScheduleResponseWrapper.failure(
            failure: failure,
            message: 'Failed to get dashboard statistics',
          );
        },
        (stats) {
          return ScheduleResponseWrapper.success(
            data: stats,
            message: 'Dashboard statistics retrieved successfully',
          );
        },
      );
    } catch (e) {
      debugPrint('Error in getEnhancedDashboardStats: $e');
      return ScheduleResponseWrapper.failure(
        failure: ServerFailure(
          message: 'Unexpected error occurred while getting dashboard statistics',
          details: e.toString(),
        ),
        message: 'Unexpected error occurred while getting dashboard statistics',
        metadata: {'error': e.toString()},
      );
    } finally {
      isLoading.value = false;
    }
  }

  Future<ScheduleResponseWrapper<Map<String, dynamic>>>
      getEnhancedClassPerformance({
    required String classId,
    DateTime? startDate,
    DateTime? endDate,
  }) async {
    try {
      isLoading.value = true;
      errorMessage.value = '';

      final result = await _analyticsRepository.getClassPerformance(
        classId: classId,
        startDate:
            startDate ?? DateTime.now().subtract(const Duration(days: 30)),
        endDate: endDate ?? DateTime.now(),
      );

      return result.fold(
        (failure) {
          errorMessage.value = failure.message;
          return ScheduleResponseWrapper.failure(
            failure: failure,
            message: 'Failed to get class performance metrics',
          );
        },
        (performance) {
          return ScheduleResponseWrapper.success(
            data: performance,
            message: 'Class performance metrics retrieved successfully',
          );
        },
      );
    } catch (e) {
      debugPrint('Error in getEnhancedClassPerformance: $e');
      return ScheduleResponseWrapper.failure(
        message: 'Unexpected error occurred while getting class performance',
        metadata: {'error': e.toString()},
        failure: ServerFailure(
          message: 'Unexpected error occurred while getting class performance',
          details: e.toString(),
        ),
      );
    } finally {
      isLoading.value = false;
    }
  }

  Future<ScheduleResponseWrapper<Map<String, dynamic>>>
      getEnhancedTeacherWorkload({
    required String teacherId,
    DateTime? startDate,
    DateTime? endDate,
  }) async {
    try {
      isLoading.value = true;
      errorMessage.value = '';

      final result = await _analyticsRepository.getTeacherWorkload(
        teacherId: teacherId,
        startDate:
            startDate ?? DateTime.now().subtract(const Duration(days: 30)),
        endDate: endDate ?? DateTime.now(),
      );

      return result.fold(
        (failure) {
          errorMessage.value = failure.message;
          return ScheduleResponseWrapper.failure(
            failure: failure,
            message: 'Failed to get teacher workload analysis',
          );
        },
        (workload) {
          return ScheduleResponseWrapper.success(
            data: workload,
            message: 'Teacher workload analysis retrieved successfully',
          );
        },
      );
    } catch (e) {
      debugPrint('Error in getEnhancedTeacherWorkload: $e');
      return ScheduleResponseWrapper.failure(
        message: 'Unexpected error occurred while getting teacher workload',
        metadata: {'error': e.toString()},
        failure: ServerFailure(
          message: 'Unexpected error occurred while getting teacher workload',
          details: e.toString(),
        ),
      );
    } finally {
      isLoading.value = false;
    }
  }

  Future<ScheduleResponseWrapper<Map<String, dynamic>>>
      getEnhancedRoomEfficiency({
    DateTime? startDate,
    DateTime? endDate,
  }) async {
    try {
      isLoading.value = true;
      errorMessage.value = '';

      final result = await _analyticsRepository.getRoomEfficiency(
        startDate:
            startDate ?? DateTime.now().subtract(const Duration(days: 30)),
        endDate: endDate ?? DateTime.now(),
      );

      return result.fold(
        (failure) {
          errorMessage.value = failure.message;
          return ScheduleResponseWrapper.failure(
            failure: failure,
            message: 'Failed to get room efficiency analysis',
          );
        },
        (efficiency) {
          return ScheduleResponseWrapper.success(
            data: efficiency,
            message: 'Room efficiency analysis retrieved successfully',
          );
        },
      );
    } catch (e) {
      debugPrint('Error in getEnhancedRoomEfficiency: $e');
      return ScheduleResponseWrapper.failure(
        message: 'Unexpected error occurred while getting room efficiency',
        metadata: {'error': e.toString()},
        failure: ServerFailure(
          message: 'Unexpected error occurred while getting room efficiency',
          details: e.toString(),
        ),
      );
    } finally {
      isLoading.value = false;
    }
  }

  // Enhanced Report Generation
  Future<ScheduleResponseWrapper<ScheduleReportEntity>> generateEnhancedReport({
    required String title,
    required String description,
    required String reportType,
    required Map<String, dynamic> filters,
  }) async {
    try {
      isLoading.value = true;
      errorMessage.value = '';

      // Validate required filters
      if (!filters.containsKey('start_date') ||
          !filters.containsKey('end_date')) {
        return ScheduleResponseWrapper.failure(
          failure: ValidationFailure(
            message: 'Start date and end date are required for report generation',
          ),
          message: 'Start date and end date are required for report generation',
          metadata: {
            'missing_fields': ['start_date', 'end_date']
          },
        );
      }

      final result = await _analyticsRepository.generateReport(
        title: title,
        description: description,
        reportType: reportType,
        generatedBy: 'current-user-id', // This should come from auth service
        filters: filters,
      );

      return result.fold(
        (failure) {
          errorMessage.value = failure.message;
          return ScheduleResponseWrapper.failure(
            failure: failure,
            message: 'Failed to generate report',
          );
        },
        (report) {
          reports.add(report);
          return ScheduleResponseWrapper.success(
            data: {
              'report_id': report.id,
              'title': report.title,
              'report_type': report.reportType,
              'generated_at': report.createdAt.toIso8601String(),
            },
            message: 'Report generated successfully',
          ).map((_) => report);
        },
      );
    } catch (e) {
      debugPrint('Error in generateEnhancedReport: $e');
      return ScheduleResponseWrapper.failure(
        message: 'Unexpected error occurred while generating report',
        metadata: {'error': e.toString()},
        failure: ServerFailure(
          message: 'Unexpected error occurred while generating report',
          details: e.toString(),
        ),
      );
    } finally {
      isLoading.value = false;
    }
  }

  // Enhanced Utilization Analysis
  Future<ScheduleResponseWrapper<List<ScheduleUtilizationEntity>>>
      getEnhancedRoomUtilization({
    required String roomId,
    String? dayOfWeek,
    DateTime? startDate,
    DateTime? endDate,
  }) async {
    try {
      isLoading.value = true;
      errorMessage.value = '';

      final result = await _analyticsRepository.getUtilizationByRoom(
        roomId: roomId,
        dayOfWeek: dayOfWeek,
        startDate:
            startDate ?? DateTime.now().subtract(const Duration(days: 7)),
        endDate: endDate ?? DateTime.now(),
      );

      return result.fold(
        (failure) {
          errorMessage.value = failure.message;
          return ScheduleResponseWrapper.failure(
            failure: failure,
            message: 'Failed to get room utilization data',
          );
        },
        (utilizationList) {
          utilization.value = utilizationList;
          return ScheduleResponseWrapper.success(
            data: {
              'room_id': roomId,
              'utilization_count': utilizationList.length,
              'utilization_data':
                  utilizationList.map((u) => u.toJson()).toList(),
            },
            message: 'Room utilization data retrieved successfully',
          ).map((_) => utilizationList);
        },
      );
    } catch (e) {
      debugPrint('Error in getEnhancedRoomUtilization: $e');
      return ScheduleResponseWrapper.failure(
        message: 'Unexpected error occurred while getting room utilization',
        metadata: {'error': e.toString()},
        failure: ServerFailure(
          message: 'Unexpected error occurred while getting room utilization',
          details: e.toString(),
        ),
      );
    } finally {
      isLoading.value = false;
    }
  }

  // Batch Analytics Processing
  Future<ScheduleResponseWrapper<Map<String, dynamic>>> processBatchAnalytics({
    required List<String> classIds,
    required List<String> subjectIds,
    required DateTime startDate,
    required DateTime endDate,
  }) async {
    try {
      isLoading.value = true;
      errorMessage.value = '';

      final Map<String, dynamic> batchResults = {
        'class_analytics': <String, dynamic>{},
        'subject_analytics': <String, dynamic>{},
        'processed_at': DateTime.now().toIso8601String(),
        'total_classes': classIds.length,
        'total_subjects': subjectIds.length,
      };

      // Process class analytics
      for (final classId in classIds) {
        final classResult = await _analyticsRepository.getClassPerformance(
          classId: classId,
          startDate: startDate,
          endDate: endDate,
        );

        classResult.fold(
          (failure) {
            batchResults['class_analytics'][classId] = {
              'error': failure.message,
              'status': 'failed',
            };
          },
          (performance) {
            batchResults['class_analytics'][classId] = {
              'data': performance,
              'status': 'success',
            };
          },
        );
      }

      // Process subject analytics
      for (final subjectId in subjectIds) {
        final subjectResult = await _analyticsRepository.getAnalyticsBySubject(
          subjectId: subjectId,
          startDate: startDate,
          endDate: endDate,
        );

        subjectResult.fold(
          (failure) {
            batchResults['subject_analytics'][subjectId] = {
              'error': failure.message,
              'status': 'failed',
            };
          },
          (analytics) {
            batchResults['subject_analytics'][subjectId] = {
              'data': analytics.map((a) => a.toJson()).toList(),
              'status': 'success',
            };
          },
        );
      }

      return ScheduleResponseWrapper.success(
        data: batchResults,
        message: 'Batch analytics processing completed',
      );
    } catch (e) {
      debugPrint('Error in processBatchAnalytics: $e');
      return ScheduleResponseWrapper.failure(
        message: 'Unexpected error occurred during batch processing',
        metadata: {'error': e.toString()},
        failure: ServerFailure(
          message: 'Unexpected error occurred during batch processing',
          details: e.toString(),
        ),
      );
    } finally {
      isLoading.value = false;
    }
  }

  // Real-time Analytics Updates
  Future<void> startRealTimeAnalyticsUpdates() async {
    // This would typically use Supabase real-time subscriptions
    // For now, we'll implement a polling mechanism
    Timer.periodic(const Duration(minutes: 5), (timer) async {
      if (isLoading.value) return; // Don't update if already loading

      try {
        await loadAnalytics();
        debugPrint('Real-time analytics updated');
      } catch (e) {
        debugPrint('Error in real-time analytics update: $e');
      }
    });
  }

  // Data Export Methods
  Future<ScheduleResponseWrapper<Map<String, dynamic>>> exportAnalyticsData({
    required String userId,
    required String format, // 'json', 'csv', 'excel'
    DateTime? startDate,
    DateTime? endDate,
  }) async {
    try {
      isLoading.value = true;
      errorMessage.value = '';

      final result = await _analyticsRepository.getAnalyticsByUser(
        userId: userId,
        startDate:
            startDate ?? DateTime.now().subtract(const Duration(days: 30)),
        endDate: endDate ?? DateTime.now(),
      );

      return result.fold(
        (failure) {
          errorMessage.value = failure.message;
          return ScheduleResponseWrapper.failure(
            failure: failure,
            message: 'Failed to export analytics data',
          );
        },
        (analyticsList) {
          final exportData = {
            'export_info': {
              'format': format,
              'exported_at': DateTime.now().toIso8601String(),
              'total_records': analyticsList.length,
              'date_range': {
                'start': startDate?.toIso8601String(),
                'end': endDate?.toIso8601String(),
              },
            },
            'data': analyticsList.map((a) => a.toJson()).toList(),
          };

          return ScheduleResponseWrapper.success(
            data: exportData,
            message: 'Analytics data exported successfully',
            metadata: {
              'format': format,
              'record_count': analyticsList.length,
            },
          );
        },
      );
    } catch (e) {
      debugPrint('Error in exportAnalyticsData: $e');
      return ScheduleResponseWrapper.failure(
        message: 'Unexpected error occurred while exporting data',
        metadata: {'error': e.toString()},
        failure: ServerFailure(
          message: 'Unexpected error occurred while exporting data',
          details: e.toString(),
        ),
      );
    } finally {
      isLoading.value = false;
    }
  }

  @override
  void onClose() {
    // Clean up any timers or subscriptions
    super.onClose();
  }
}
