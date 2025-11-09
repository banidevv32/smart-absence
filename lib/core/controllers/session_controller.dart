import 'package:get/get.dart';
import '../services/session_service.dart';
import '../../domain/entities/user_entity.dart';
import '../../routes/app_pages.dart';

class SessionController extends GetxController {
  final SessionService _sessionService = SessionService.instance;

  // Observable states
  final RxBool isLoggedIn = false.obs;
  final Rx<UserEntity?> currentUser = Rx<UserEntity?>(null);
  final RxString userRole = ''.obs;
  final RxBool isLoading = true.obs;

  @override
  void onInit() {
    super.onInit();
    _initializeSession();
  }

  /// Initialize session on app startup
  Future<void> _initializeSession() async {
    try {
      isLoading.value = true;

      // Check if user is logged in
      final loggedIn = await _sessionService.isLoggedIn();
      isLoggedIn.value = loggedIn;

      if (loggedIn) {
        // Get current user data
        final user = await _sessionService.getCurrentUser();
        if (user != null) {
          currentUser.value = user;
          userRole.value = user.role;
        } else {
          // Session data corrupted, clear it
          await _sessionService.clearSession();
          isLoggedIn.value = false;
        }
      }
    } catch (e) {
      // Handle any errors during session initialization
      await _sessionService.clearSession();
      isLoggedIn.value = false;
    } finally {
      isLoading.value = false;
    }
  }

  /// Login user and save session
  Future<void> login(UserEntity user) async {
    try {
      await _sessionService.saveSession(user);
      currentUser.value = user;
      isLoggedIn.value = true;
      userRole.value = user.role;

      // Navigate based on role
      _navigateBasedOnRole(user.role);
    } catch (e) {
      Get.snackbar(
        'Error',
        'Failed to save session: ${e.toString()}',
        snackPosition: SnackPosition.BOTTOM,
      );
    }
  }

  /// Logout user and clear session
  Future<void> logout() async {
    try {
      await _sessionService.clearSession();
      currentUser.value = null;
      isLoggedIn.value = false;
      userRole.value = '';

      // Navigate to login page
      Get.offAllNamed(Routes.login);
    } catch (e) {
      Get.snackbar(
        'Error',
        'Failed to logout: ${e.toString()}',
        snackPosition: SnackPosition.BOTTOM,
      );
    }
  }

  /// Update current user data
  Future<void> updateUser(UserEntity user) async {
    try {
      await _sessionService.updateUser(user);
      currentUser.value = user;
      userRole.value = user.role;
    } catch (e) {
      Get.snackbar(
        'Error',
        'Failed to update user: ${e.toString()}',
        snackPosition: SnackPosition.BOTTOM,
      );
    }
  }

  /// Check if user has specific role
  bool hasRole(String role) {
    return userRole.value == role;
  }

  /// Check if user is admin
  bool get isAdmin => hasRole('admin');

  /// Check if user is teacher
  bool get isTeacher => hasRole('teacher');

  /// Check if user is student
  bool get isStudent => hasRole('student') || hasRole('user');

  /// Get route name based on user role (for middleware, no navigation)
  String _getRouteByRole(String role) {
    switch (role.toLowerCase()) {
      case 'super_admin':
        return Routes.superAdminMain;
      case 'teacher':
        return Routes.teacherMain;
      case 'student':
      case 'user':
      default:
        return Routes.main;
    }
  }

  /// Navigate based on user role
  void _navigateBasedOnRole(String role) {
    final route = _getRouteByRole(role);
    Get.offAllNamed(route);
  }

  /// Force navigation based on current role
  void navigateBasedOnCurrentRole() {
    if (isLoggedIn.value && userRole.value.isNotEmpty) {
      _navigateBasedOnRole(userRole.value);
    } else {
      Get.offAllNamed(Routes.login);
    }
  }

  /// Get route for current role (for middleware use, no navigation)
  String? getRouteForCurrentRole() {
    if (isLoggedIn.value && userRole.value.isNotEmpty) {
      return _getRouteByRole(userRole.value);
    }
    return Routes.login;
  }

  /// Check session validity and refresh if needed
  Future<void> refreshSession() async {
    try {
      if (isLoggedIn.value) {
        final user = await _sessionService.getCurrentUser();
        if (user != null) {
          currentUser.value = user;
          userRole.value = user.role;
        } else {
          await logout();
        }
      }
    } catch (e) {
      await logout();
    }
  }

  /// Get session info for debugging
  Future<Map<String, dynamic>> getSessionInfo() async {
    return await _sessionService.getSessionInfo();
  }

  /// Check if session is expired
  Future<bool> isSessionExpired() async {
    return await _sessionService.isSessionExpired();
  }
}
