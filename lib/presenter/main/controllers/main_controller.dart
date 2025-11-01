import 'package:get/get.dart';
import 'package:smart_absence/domain/repositories/auth_repository.dart';
import 'package:smart_absence/domain/repositories/main_dashboard_repository.dart';
import 'package:smart_absence/domain/entities/main_dashboard_entity.dart';
import 'package:smart_absence/domain/failures/failure.dart';
import 'package:smart_absence/routes/app_pages.dart';
import 'package:smart_absence/core/utils/logger.dart';

class MainController extends GetxController {
  final RxString greeting = ''.obs;
  final RxString userName = 'Sarah'.obs;
  final RxInt presentDays = 23.obs;
  final RxInt lateDays = 2.obs;
  final RxBool hasAttendedToday = false.obs;
  final RxBool isLoading = false.obs;
  final RxString errorMessage = ''.obs;
  final RxBool hasError = false.obs;

  // Current active schedule data
  final RxString currentClass = ''.obs;
  final RxString currentSubject = ''.obs;
  final RxString currentScheduleDisplay = ''.obs;
  final RxBool hasActiveSchedule = false.obs;

  final IAuthRepository _authRepository;
  final IMainDashboardRepository _dashboardRepository;

  MainController(
    this._authRepository,
    this._dashboardRepository,
  );

  @override
  void onInit() {
    super.onInit();
    _setGreeting();
    _loadDashboardData();
  }

  void _setGreeting() {
    final hour = DateTime.now().hour;
    if (hour < 12) {
      greeting.value = 'Selamat pagi';
    } else if (hour < 15) {
      greeting.value = 'Selamat siang';
    } else if (hour < 18) {
      greeting.value = 'Selamat sore';
    } else {
      greeting.value = 'Selamat malam';
    }
  }

  Future<void> _loadDashboardData() async {
    try {
      isLoading.value = true;
      hasError.value = false;
      errorMessage.value = '';

      final currentUserOption = await _authRepository.getSignedInUser();
      if (currentUserOption.isNone()) {
        _handleError('User not authenticated');
        return;
      }

      final currentUser =
          currentUserOption.getOrElse(() => throw Exception('No user'));
      final result =
          await _dashboardRepository.getMainDashboard(currentUser.id);

      result.fold(
        (failure) => _handleError(_getErrorMessage(failure)),
        (dashboard) => _updateDashboardData(dashboard),
      );
    } catch (e) {
      Logger.error('Unexpected error loading dashboard: $e');
      _handleError('Unexpected error occurred');
    } finally {
      isLoading.value = false;
    }
  }

  void _updateDashboardData(MainDashboardEntity dashboard) {
    userName.value = dashboard.userName;
    presentDays.value = dashboard.presentDays;
    lateDays.value = dashboard.lateDays;
    hasAttendedToday.value = dashboard.hasAttendedToday;

    // Update current active schedule data
    if (dashboard.currentActiveSchedule != null) {
      final schedule = dashboard.currentActiveSchedule!;
      currentClass.value = schedule.className;
      currentSubject.value = schedule.subjectName;
      currentScheduleDisplay.value = schedule.displayText;
      hasActiveSchedule.value = true;
    } else {
      currentClass.value = '';
      currentSubject.value = '';
      currentScheduleDisplay.value = 'Tidak ada jadwal aktif';
      hasActiveSchedule.value = false;
    }

    Logger.info('Dashboard data updated successfully');
  }

  void _handleError(String message) {
    hasError.value = true;
    errorMessage.value = message;
    Logger.error('Dashboard error: $message');
  }

  String _getErrorMessage(Failure failure) {
    switch (failure.runtimeType) {
      case DatabaseFailure:
        return 'Database error occurred. Please try again.';
      case AuthFailure:
        return 'Authentication error. Please login again.';
      case ServerFailure:
        return 'Server error occurred. Please try again later.';
      case NetworkFailure:
        return 'Network error. Please check your connection.';
      default:
        return 'An unexpected error occurred. Please try again.';
    }
  }

  Future<void> refreshDashboard() async {
    try {
      isLoading.value = true;
      hasError.value = false;
      errorMessage.value = '';

      final currentUserOption = await _authRepository.getSignedInUser();
      if (currentUserOption.isNone()) {
        _handleError('User not authenticated');
        return;
      }

      final currentUser =
          currentUserOption.getOrElse(() => throw Exception('No user'));
      final result =
          await _dashboardRepository.refreshDashboard(currentUser.email);

      result.fold(
        (failure) => _handleError(_getErrorMessage(failure)),
        (dashboard) => _updateDashboardData(dashboard),
      );
    } catch (e) {
      Logger.error('Unexpected error refreshing dashboard: $e');
      _handleError('Unexpected error occurred');
    } finally {
      isLoading.value = false;
    }
  }

  void navigateToAttendance() {
    try {
      Logger.info('Navigating to attendance page');
      Get.toNamed('/attendance');
    } catch (e) {
      Logger.error('Error navigating to attendance: $e');
      _handleError('Navigation error occurred');
    }
  }

  void navigateToHistory() {
    try {
      Logger.info('Navigating to history page');
      Get.toNamed('/history');
    } catch (e) {
      Logger.error('Error navigating to history: $e');
      _handleError('Navigation error occurred');
    }
  }

  Future<void> logout() async {
    try {
      isLoading.value = true;
      Logger.info('Logging out user');

      final result = await _authRepository.signOut();

      result.fold(
        (failure) {
          Logger.error('Logout failed: ${failure.message}');
          _handleError('Logout failed. Please try again.');
          isLoading.value = false;
        },
        (success) {
          Logger.info('User logged out successfully');
          Get.offAllNamed(Routes.login);
        },
      );
    } catch (e) {
      Logger.error('Unexpected error during logout: $e');
      _handleError('Logout error occurred');
      isLoading.value = false;
    }
  }

  void retry() {
    _loadDashboardData();
  }

  void clearError() {
    hasError.value = false;
    errorMessage.value = '';
  }
}
