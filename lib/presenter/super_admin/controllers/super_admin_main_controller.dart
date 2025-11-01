import 'dart:async';
import 'package:get/get.dart';
import 'package:smart_absence/routes/app_pages.dart';
import '../../../core/utils/failures.dart';
import '../../../core/controllers/session_controller.dart';
import '../../../domain/entities/system_dashboard_entity.dart';
import '../../../domain/entities/system_notification_entity.dart';
import '../../../domain/entities/user_entity.dart';
import '../../../domain/repositories/super_admin_repository.dart';

class SuperAdminMainController extends GetxController {
  final ISuperAdminRepository _superAdminRepository;

  SuperAdminMainController(
      {required ISuperAdminRepository superAdminRepository})
      : _superAdminRepository = superAdminRepository;

  // Observable variables
  final RxInt totalTeachers = 0.obs;
  final RxInt totalStudents = 0.obs;
  final RxInt totalAugmentations = 0.obs;
  final RxInt totalClasses = 0.obs;
  final RxInt totalSubjects = 0.obs;
  final RxInt totalSchedules = 0.obs;
  final RxInt totalAttendanceRecords = 0.obs;

  final RxDouble attendancePercentage = 0.0.obs;
  final RxDouble serverUptime = 0.0.obs;
  final RxDouble storageUsage = 0.0.obs;

  final RxString currentDate = ''.obs;
  final RxBool isLoading = false.obs;
  final RxString errorMessage = ''.obs;

  // Dashboard data
  final Rx<SystemDashboardEntity?> dashboardData =
      Rx<SystemDashboardEntity?>(null);
  final RxList<SystemNotificationEntity> recentNotifications =
      <SystemNotificationEntity>[].obs;
  final RxList<UserEntity> recentUsers = <UserEntity>[].obs;

  @override
  void onInit() {
    super.onInit();
    updateCurrentDate();
    loadDashboardData();
    loadRecentNotifications();
    loadRecentUsers();
    _startPeriodicRefresh();
  }

  @override
  void onClose() {
    _stopPeriodicRefresh();
    super.onClose();
  }

  void updateCurrentDate() {
    final now = DateTime.now();
    final months = [
      'Januari',
      'Februari',
      'Maret',
      'April',
      'Mei',
      'Juni',
      'Juli',
      'Agustus',
      'September',
      'Oktober',
      'November',
      'Desember'
    ];
    currentDate.value = '${now.day} ${months[now.month - 1]} ${now.year}';
  }

  Future<void> loadDashboardData() async {
    isLoading.value = true;
    errorMessage.value = '';

    try {
      final result = await _superAdminRepository.getSystemDashboard();

      result.fold(
        (failure) {
          errorMessage.value = failure.message;
          _handleError(failure);
        },
        (data) {
          dashboardData.value = data;
          _updateDashboardMetrics(data);
        },
      );
    } catch (e) {
      errorMessage.value = e.toString();
    } finally {
      isLoading.value = false;
    }
  }

  void _updateDashboardMetrics(SystemDashboardEntity data) {
    totalTeachers.value = data.totalTeachers;
    totalStudents.value = data.totalStudents;
    totalAugmentations.value = data.totalAugmentationSessions;
    totalClasses.value = data.totalClasses;
    totalSubjects.value = data.totalSubjects;
    totalSchedules.value = data.totalSchedules;
    totalAttendanceRecords.value = data.totalAttendanceRecords;

    // Calculate attendance percentage with better logic
    if (data.totalStudents > 0) {
      attendancePercentage.value =
          (data.totalAttendanceRecords / data.totalStudents * 100)
              .clamp(0.0, 100.0);
    } else {
      attendancePercentage.value = 0.0;
    }

    // Set server uptime with realistic values
    serverUptime.value = data.systemUptime.clamp(0.0, 100.0);

    // Calculate storage usage percentage
    if (data.totalStorageSize > 0) {
      storageUsage.value = (data.usedStorageSize / data.totalStorageSize * 100)
          .clamp(0.0, 100.0);
    } else {
      storageUsage.value = 0.0;
    }
  }

  Future<void> refreshDashboard() async {
    await loadDashboardData();
    await loadRecentNotifications();
    await loadRecentUsers();
  }

  Future<void> loadRecentNotifications() async {
    try {
      final result = await _superAdminRepository.getSystemNotifications(
        limit: 5,
        isRead: false,
      );

      result.fold(
        (failure) {
          errorMessage.value = failure.message;
        },
        (notifications) {
          recentNotifications.value = notifications;
        },
      );
    } catch (e) {
      errorMessage.value = e.toString();
    }
  }

  Future<void> loadRecentUsers() async {
    try {
      final result = await _superAdminRepository.getAllUsers(limit: 5);

      result.fold(
        (failure) {
          errorMessage.value = failure.message;
        },
        (users) {
          recentUsers.value = users;
        },
      );
    } catch (e) {
      errorMessage.value = e.toString();
    }
  }

  Future<void> markNotificationAsRead(String notificationId) async {
    try {
      final result = await _superAdminRepository.markNotificationAsRead(
        notificationId: notificationId,
      );

      result.fold(
        (failure) {
          errorMessage.value = failure.message;
        },
        (notification) {
          // Update the notification in the list
          final index =
              recentNotifications.indexWhere((n) => n.id == notificationId);
          if (index != -1) {
            recentNotifications[index] = notification;
          }
        },
      );
    } catch (e) {
      errorMessage.value = e.toString();
    }
  }

  Future<void> generateSystemReport({
    required String title,
    required String description,
    required String reportType,
    required Map<String, dynamic> filters,
  }) async {
    isLoading.value = true;
    errorMessage.value = '';

    try {
      final result = await _superAdminRepository.generateSystemReport(
        title: title,
        description: description,
        reportType: reportType,
        filters: filters,
      );

      result.fold(
        (failure) {
          errorMessage.value = failure.message;
          _handleError(failure);
        },
        (report) {
          Get.snackbar(
            'Success',
            'Report generated successfully',
            snackPosition: SnackPosition.TOP,
          );
        },
      );
    } catch (e) {
      errorMessage.value = e.toString();
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> exportSystemData({
    required String format,
    required DateTime startDate,
    required DateTime endDate,
    List<String>? dataTypes,
  }) async {
    isLoading.value = true;
    errorMessage.value = '';

    try {
      final result = await _superAdminRepository.exportSystemData(
        format: format,
        startDate: startDate,
        endDate: endDate,
        dataTypes: dataTypes,
      );

      result.fold(
        (failure) {
          errorMessage.value = failure.message;
          _handleError(failure);
        },
        (data) {
          Get.snackbar(
            'Success',
            'Data exported successfully',
            snackPosition: SnackPosition.TOP,
          );
        },
      );
    } catch (e) {
      errorMessage.value = e.toString();
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> performSystemMaintenance(String maintenanceType) async {
    isLoading.value = true;
    errorMessage.value = '';

    try {
      final result = await _superAdminRepository.performSystemMaintenance(
        maintenanceType: maintenanceType,
      );

      result.fold(
        (failure) {
          errorMessage.value = failure.message;
          _handleError(failure);
        },
        (success) {
          if (success) {
            Get.snackbar(
              'Success',
              'System maintenance completed successfully',
              snackPosition: SnackPosition.TOP,
            );
          }
        },
      );
    } catch (e) {
      errorMessage.value = e.toString();
    } finally {
      isLoading.value = false;
    }
  }

  void _handleError(Failure failure) {
    String message = 'An error occurred';

    if (failure is NetworkFailure) {
      message = 'Network error. Please check your connection.';
    } else if (failure is ServerFailure) {
      message = 'Server error: ${failure.message}';
    } else if (failure is ValidationFailure) {
      message = 'Validation error: ${failure.message}';
    } else if (failure is AuthenticationFailure) {
      message = 'Authentication error: ${failure.message}';
    } else if (failure is AuthorizationFailure) {
      message = 'Authorization error: ${failure.message}';
    } else if (failure is NotFoundFailure) {
      message = 'Resource not found: ${failure.message}';
    }

    Get.snackbar(
      'Error',
      message,
      snackPosition: SnackPosition.TOP,
    );
  }

  void navigateToTeacherFeatures() {
    Get.toNamed('/teacher-features');
  }

  void navigateToAccountManagement() {
    Get.toNamed(Routes.account);
  }

  void navigateToPhotoAugmentation() {
    Get.toNamed(Routes.augmentationHistory);
  }

  void navigateToSystemReports() {
    Get.toNamed('/system-reports');
  }

  void navigateToSystemAnalytics() {
    Get.toNamed('/system-analytics');
  }

  void navigateToUserManagement() {
    Get.toNamed('/user-management');
  }

  void navigateToSystemSettings() {
    Get.toNamed('/system-settings');
  }

  Future<void> logout() async {
    try {
      final sessionController = Get.find<SessionController>();
      await sessionController.logout();
    } catch (e) {
      Get.snackbar(
        'Error',
        'Failed to logout: ${e.toString()}',
        snackPosition: SnackPosition.BOTTOM,
      );
    }
  }

  // Periodic refresh for real-time updates
  Timer? _refreshTimer;

  void _startPeriodicRefresh() {
    _refreshTimer = Timer.periodic(const Duration(minutes: 2), (timer) {
      if (!isLoading.value) {
        loadDashboardData();
      }
    });
  }

  void _stopPeriodicRefresh() {
    _refreshTimer?.cancel();
    _refreshTimer = null;
  }

  // Get system performance metrics
  Map<String, dynamic> getSystemPerformanceMetrics() {
    final data = dashboardData.value;
    if (data == null) return {};

    return {
      'response_time': data.performanceMetrics['response_time'] ?? 0,
      'cpu_usage': data.performanceMetrics['cpu_usage'] ?? 0,
      'memory_usage': data.performanceMetrics['memory_usage'] ?? 0,
      'database_connections':
          data.performanceMetrics['database_connections'] ?? 0,
    };
  }

  // Get system health status
  String getSystemHealthStatus() {
    final data = dashboardData.value;
    if (data == null) return 'Unknown';

    final uptime = data.systemUptime;
    final errors = data.errorMetrics['total_errors'] ?? 0;
    final criticalErrors = data.errorMetrics['critical_errors'] ?? 0;

    if (criticalErrors > 0) return 'Critical';
    if (uptime < 95) return 'Degraded';
    if (errors > 5) return 'Warning';
    return 'Healthy';
  }

  // Get storage information
  Map<String, dynamic> getStorageInfo() {
    final data = dashboardData.value;
    if (data == null) return {};

    return {
      'used': data.usedStorageSize,
      'total': data.totalStorageSize,
      'percentage': data.storageUsage,
      'available': data.totalStorageSize - data.usedStorageSize,
    };
  }

  // Get recent activity summary
  Map<String, dynamic> getRecentActivity() {
    final data = dashboardData.value;
    if (data == null) return {};

    return data.recentActivity;
  }
}
