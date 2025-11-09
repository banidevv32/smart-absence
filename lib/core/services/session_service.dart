import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../../domain/entities/user_entity.dart';

class SessionService {
  static const String _userKey = 'user_session';
  static const String _isLoggedInKey = 'is_logged_in';
  static const String _lastLoginKey = 'last_login';

  static SessionService? _instance;
  static SessionService get instance {
    _instance ??= SessionService._();
    return _instance!;
  }

  SessionService._();

  SharedPreferences? _prefs;
  bool _isSaving = false;

  Future<void> init() async {
    _prefs ??= await SharedPreferences.getInstance();
  }

  /// Save user session data
  Future<void> saveSession(UserEntity user) async {
    // Prevent recursive calls
    if (_isSaving) {
      return;
    }

    _isSaving = true;
    try {
      await init();
      await _prefs!.setBool(_isLoggedInKey, true);
      await _prefs!.setString(
          _userKey,
          jsonEncode({
            'id': user.id,
            'email': user.email,
            'name': user.name,
            'phone': user.phone,
            'photoUrl': user.photoUrl,
            'role': user.role,
            'createdAt': user.createdAt.toIso8601String(),
            'updatedAt': user.updatedAt.toIso8601String(),
          }));
      await _prefs!.setString(_lastLoginKey, DateTime.now().toIso8601String());
    } finally {
      _isSaving = false;
    }
  }

  /// Get current user session
  Future<UserEntity?> getCurrentUser() async {
    await init();
    final isLoggedIn = _prefs!.getBool(_isLoggedInKey) ?? false;

    if (!isLoggedIn) return null;

    final userJson = _prefs!.getString(_userKey);
    if (userJson == null) return null;

    try {
      final userData = jsonDecode(userJson);
      return UserEntity(
        id: userData['id'],
        email: userData['email'],
        name: userData['name'],
        phone: userData['phone'],
        photoUrl: userData['photoUrl'],
        role: userData['role'],
        createdAt: DateTime.parse(userData['createdAt']),
        updatedAt: DateTime.parse(userData['updatedAt']),
      );
    } catch (e) {
      return null;
    }
  }

  /// Check if user is logged in
  Future<bool> isLoggedIn() async {
    await init();
    return _prefs!.getBool(_isLoggedInKey) ?? false;
  }

  /// Get user role
  Future<String?> getUserRole() async {
    final user = await getCurrentUser();
    return user?.role;
  }

  /// Check if user has specific role
  Future<bool> hasRole(String role) async {
    final userRole = await getUserRole();
    return userRole == role;
  }

  /// Check if user is admin
  Future<bool> isAdmin() async {
    return await hasRole('admin');
  }

  /// Check if user is teacher
  Future<bool> isTeacher() async {
    return await hasRole('teacher');
  }

  /// Check if user is student
  Future<bool> isStudent() async {
    return await hasRole('student') || await hasRole('user');
  }

  /// Get last login time
  Future<DateTime?> getLastLogin() async {
    await init();
    final lastLoginString = _prefs!.getString(_lastLoginKey);
    if (lastLoginString == null) return null;

    try {
      return DateTime.parse(lastLoginString);
    } catch (e) {
      return null;
    }
  }

  /// Clear session (logout)
  Future<void> clearSession() async {
    await init();
    await _prefs!.remove(_userKey);
    await _prefs!.remove(_isLoggedInKey);
    await _prefs!.remove(_lastLoginKey);
  }

  /// Update user data in session
  Future<void> updateUser(UserEntity user) async {
    await saveSession(user);
  }

  /// Check if session is expired (optional - for future use)
  Future<bool> isSessionExpired(
      {Duration maxAge = const Duration(days: 30)}) async {
    final lastLogin = await getLastLogin();
    if (lastLogin == null) return true;

    return DateTime.now().difference(lastLogin) > maxAge;
  }

  /// Get session info for debugging
  Future<Map<String, dynamic>> getSessionInfo() async {
    await init();
    return {
      'isLoggedIn': await isLoggedIn(),
      'user': await getCurrentUser(),
      'lastLogin': await getLastLogin(),
      'role': await getUserRole(),
    };
  }
}
