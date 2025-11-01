import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:geolocator/geolocator.dart';
import 'package:camera/camera.dart';
import 'package:device_info_plus/device_info_plus.dart';
import 'package:mongo_dart/mongo_dart.dart';
import 'package:smart_absence/domain/repositories/auth_repository.dart';
import 'dart:io';
import '../../../domain/entities/attendance_entity.dart';
import '../../../domain/entities/attendance_analytics_entity.dart';
import '../../../domain/entities/attendance_report_entity.dart';
import '../../../domain/entities/attendance_notification_entity.dart';
import '../../../domain/repositories/attendance_repository.dart';

class AttendanceDataProcessingController extends GetxController {
  final _attendanceRepository = Get.find<IAttendanceRepository>();

  // Camera and location state
  late CameraController? cameraController;
  final RxBool isInitialized = false.obs;
  final RxBool isScanning = false.obs;
  final RxBool isFaceDetected = false.obs;
  final RxString locationName = 'Mencari lokasi...'.obs;
  final RxBool isLocationValid = false.obs;
  final RxString currentTime = ''.obs;

  // Attendance data
  final RxList<AttendanceEntity> todayAttendance = <AttendanceEntity>[].obs;
  final RxList<AttendanceAnalyticsEntity> userAnalytics =
      <AttendanceAnalyticsEntity>[].obs;
  final RxList<AttendanceReportEntity> userReports =
      <AttendanceReportEntity>[].obs;
  final RxList<AttendanceNotificationEntity> notifications =
      <AttendanceNotificationEntity>[].obs;

  // Loading states
  final RxBool isLoadingAttendance = false.obs;
  final RxBool isLoadingAnalytics = false.obs;
  final RxBool isLoadingReports = false.obs;
  final RxBool isLoadingNotifications = false.obs;
  final RxBool isCreatingAttendance = false.obs;
  final RxBool isGeneratingReport = false.obs;

  // Error states
  final RxString errorMessage = ''.obs;
  final RxBool hasError = false.obs;

  // Analytics data
  final RxDouble overallAttendancePercentage = 0.0.obs;
  final RxInt totalSessions = 0.obs;
  final RxInt presentCount = 0.obs;
  final RxInt lateCount = 0.obs;
  final RxInt absentCount = 0.obs;
  final RxInt excusedCount = 0.obs;

  // Device info
  final RxMap<String, dynamic> deviceInfo = <String, dynamic>{}.obs;
  final RxString ipAddress = ''.obs;

  @override
  void onInit() {
    super.onInit();
    initializeCamera();
    getCurrentLocation();
    updateTime();
    getDeviceInfo();
    loadTodayAttendance();
    loadUserAnalytics();
    loadNotifications();
  }

  @override
  void onClose() {
    cameraController?.dispose();
    super.onClose();
  }

  Future<void> initializeCamera() async {
    try {
      final cameras = await availableCameras();
      if (cameras.isEmpty) return;

      final frontCamera = cameras.firstWhere(
        (camera) => camera.lensDirection == CameraLensDirection.front,
        orElse: () => cameras.first,
      );

      cameraController = CameraController(
        frontCamera,
        ResolutionPreset.medium,
        enableAudio: false,
      );

      await cameraController!.initialize();
      isInitialized.value = true;
    } catch (e) {
      _handleError('Error initializing camera: $e');
    }
  }

  Future<void> getCurrentLocation() async {
    try {
      final permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        await Geolocator.requestPermission();
      }

      await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.high,
      );

      // Reverse geocoding would be implemented here
      locationName.value = 'SMA Negeri 1 Jakarta';
      isLocationValid.value = true;
    } catch (e) {
      _handleError('Error getting location: $e');
      locationName.value = 'Lokasi tidak ditemukan';
      isLocationValid.value = false;
    }
  }

  Future<void> getDeviceInfo() async {
    try {
      final deviceInfoPlugin = DeviceInfoPlugin();
      if (Platform.isAndroid) {
        final androidInfo = await deviceInfoPlugin.androidInfo;
        deviceInfo.value = {
          'platform': 'android',
          'model': androidInfo.model,
          'brand': androidInfo.brand,
          'version': androidInfo.version.release,
          'sdk': androidInfo.version.sdkInt,
        };
      } else if (Platform.isIOS) {
        final iosInfo = await deviceInfoPlugin.iosInfo;
        deviceInfo.value = {
          'platform': 'ios',
          'model': iosInfo.model,
          'name': iosInfo.name,
          'version': iosInfo.systemVersion,
          'identifier': iosInfo.identifierForVendor,
        };
      }
    } catch (e) {
      _handleError('Error getting device info: $e');
    }
  }

  void updateTime() {
    currentTime.value =
        DateTime.now().toLocal().toString().split(' ')[1].substring(0, 5) +
            ' WIB';
  }

  Future<void> loadTodayAttendance() async {
    try {
      isLoadingAttendance.value = true;
      hasError.value = false;

      final currentUserOption =
          await Get.find<IAuthRepository>().getSignedInUser();
      if (currentUserOption.isNone()) {
        _handleError('User not authenticated');
        return;
      }

      final currentUser =
          currentUserOption.getOrElse(() => throw Exception('No user'));

      final result = await _attendanceRepository.getTodayAttendance(
        userId: currentUser.id,
      );

      result.fold(
        (failure) => _handleError(failure.message),
        (attendances) {
          todayAttendance.assignAll(attendances);
          _calculateTodayStats(attendances);
        },
      );
    } catch (e) {
      _handleError('Error loading today\'s attendance: $e');
    } finally {
      isLoadingAttendance.value = false;
    }
  }

  Future<void> loadUserAnalytics() async {
    try {
      isLoadingAnalytics.value = true;
      hasError.value = false;

      final currentUserOption =
          await Get.find<IAuthRepository>().getSignedInUser();
      if (currentUserOption.isNone()) {
        _handleError('User not authenticated');
        return;
      }

      final currentUser =
          currentUserOption.getOrElse(() => throw Exception('No user'));

      final result = await _attendanceRepository.getUserAnalytics(
        userId: currentUser.id,
        startDate: DateTime.now().subtract(const Duration(days: 30)),
        endDate: DateTime.now(),
      );

      result.fold(
        (failure) => _handleError(failure.message),
        (analytics) {
          userAnalytics.assignAll(analytics);
          _calculateOverallStats(analytics);
        },
      );
    } catch (e) {
      _handleError('Error loading analytics: $e');
    } finally {
      isLoadingAnalytics.value = false;
    }
  }

  Future<void> loadNotifications() async {
    try {
      isLoadingNotifications.value = true;
      hasError.value = false;

      final currentUserOption =
          await Get.find<IAuthRepository>().getSignedInUser();
      if (currentUserOption.isNone()) {
        _handleError('User not authenticated');
        return;
      }

      final currentUser =
          currentUserOption.getOrElse(() => throw Exception('No user'));

      final result = await _attendanceRepository.getUserNotifications(
        userId: currentUser.id,
        limit: 20,
      );

      result.fold(
        (failure) => _handleError(failure.message),
        (notificationsList) {
          notifications.assignAll(notificationsList);
        },
      );
    } catch (e) {
      _handleError('Error loading notifications: $e');
    } finally {
      isLoadingNotifications.value = false;
    }
  }

  Future<void> createAttendance({
    required String subjectId,
    required String scheduleId,
    required double latitude,
    required double longitude,
    String? faceId,
    String? notes,
  }) async {
    try {
      isCreatingAttendance.value = true;
      hasError.value = false;

      final currentUserOption =
          await Get.find<IAuthRepository>().getSignedInUser();
      if (currentUserOption.isNone()) {
        _handleError('User not authenticated');
        return;
      }

      final currentUser =
          currentUserOption.getOrElse(() => throw Exception('No user'));

      final result = await _attendanceRepository.createAttendance(
        userId: currentUser.id,
        subjectId: subjectId,
        scheduleId: scheduleId,
        latitude: latitude,
        longitude: longitude,
        faceId: faceId,
        notes: notes,
        deviceInfo: Map<String, dynamic>.from(deviceInfo),
        ipAddress: ipAddress.value,
        locationAccuracy: 10.0, // This would be calculated from GPS
        isManual: false,
      );

      result.fold(
        (failure) => _handleError(failure.message),
        (attendance) {
          todayAttendance.insert(0, attendance);
          _showSuccessMessage('Attendance recorded successfully');
          loadUserAnalytics(); // Refresh analytics
        },
      );
    } catch (e) {
      _handleError('Error creating attendance: $e');
    } finally {
      isCreatingAttendance.value = false;
    }
  }

  Future<void> generateReport({
    required AttendanceReportType reportType,
    required Map<String, dynamic> filters,
  }) async {
    try {
      isGeneratingReport.value = true;
      hasError.value = false;

      final currentUserOption =
          await Get.find<IAuthRepository>().getSignedInUser();
      if (currentUserOption.isNone()) {
        _handleError('User not authenticated');
        return;
      }

      final currentUser =
          currentUserOption.getOrElse(() => throw Exception('No user'));

      final result = await _attendanceRepository.generateReport(
        reportType: reportType,
        filters: filters,
        generatedBy: currentUser.id,
      );

      result.fold(
        (failure) => _handleError(failure.message),
        (report) {
          userReports.insert(0, report);
          _showSuccessMessage('Report generated successfully');
        },
      );
    } catch (e) {
      _handleError('Error generating report: $e');
    } finally {
      isGeneratingReport.value = false;
    }
  }

  Future<void> markNotificationAsRead(String notificationId) async {
    try {
      final result =
          await _attendanceRepository.markNotificationAsRead(notificationId);

      result.fold(
        (failure) => _handleError(failure.message),
        (success) {
          if (success) {
            final index =
                notifications.indexWhere((n) => n.id == notificationId);
            if (index != -1) {
              notifications[index] =
                  notifications[index].copyWith(isRead: true);
            }
          }
        },
      );
    } catch (e) {
      _handleError('Error marking notification as read: $e');
    }
  }

  Future<void> markAllNotificationsAsRead() async {
    try {
      final currentUserOption =
          await Get.find<IAuthRepository>().getSignedInUser();
      if (currentUserOption.isNone()) {
        _handleError('User not authenticated');
        return;
      }

      final currentUser =
          currentUserOption.getOrElse(() => throw Exception('No user'));

      final result = await _attendanceRepository
          .markAllNotificationsAsRead(currentUser.id);

      result.fold(
        (failure) => _handleError(failure.message),
        (success) {
          if (success) {
            for (int i = 0; i < notifications.length; i++) {
              notifications[i] = notifications[i].copyWith(isRead: true);
            }
          }
        },
      );
    } catch (e) {
      _handleError('Error marking all notifications as read: $e');
    }
  }

  void _calculateTodayStats(List<AttendanceEntity> attendances) {
    totalSessions.value = attendances.length;
    presentCount.value = attendances.where((a) => a.isPresent).length;
    lateCount.value = attendances.where((a) => a.isLate).length;
    absentCount.value = attendances.where((a) => a.isAbsent).length;
    excusedCount.value = attendances.where((a) => a.isExcused).length;

    if (totalSessions.value > 0) {
      overallAttendancePercentage.value =
          ((presentCount.value + lateCount.value) / totalSessions.value) * 100;
    }
  }

  void _calculateOverallStats(List<AttendanceAnalyticsEntity> analytics) {
    if (analytics.isEmpty) return;

    final totalSessionsCount =
        analytics.fold(0, (sum, a) => sum + a.totalSessions);
    final totalPresent = analytics.fold(0, (sum, a) => sum + a.presentCount);
    final totalLate = analytics.fold(0, (sum, a) => sum + a.lateCount);
    final totalAbsent = analytics.fold(0, (sum, a) => sum + a.absentCount);
    final totalExcused = analytics.fold(0, (sum, a) => sum + a.excusedCount);

    totalSessions.value = totalSessionsCount;
    presentCount.value = totalPresent;
    lateCount.value = totalLate;
    absentCount.value = totalAbsent;
    excusedCount.value = totalExcused;

    if (totalSessionsCount > 0) {
      overallAttendancePercentage.value =
          ((totalPresent + totalLate) / totalSessionsCount) * 100;
    }
  }

  void _handleError(String message) {
    errorMessage.value = message;
    hasError.value = true;
    debugPrint('Error: $message');
  }

  void _showSuccessMessage(String message) {
    Get.snackbar(
      'Success',
      message,
      snackPosition: SnackPosition.TOP,
      backgroundColor: Colors.green,
      colorText: Colors.white,
      duration: const Duration(seconds: 3),
    );
  }

  void clearError() {
    hasError.value = false;
    errorMessage.value = '';
  }

  // Getters for UI
  int get unreadNotificationCount =>
      notifications.where((n) => n.isUnread).length;
  bool get hasUnreadNotifications => unreadNotificationCount > 0;
  bool get isGoodAttendance => overallAttendancePercentage.value >= 80.0;
  bool get isPoorAttendance => overallAttendancePercentage.value < 60.0;
  bool get isWarningLevel =>
      overallAttendancePercentage.value >= 60.0 &&
      overallAttendancePercentage.value < 80.0;
}
