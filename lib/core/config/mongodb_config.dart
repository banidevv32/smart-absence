import 'dart:async';
import 'package:mongo_dart/mongo_dart.dart';
import 'package:crypto/crypto.dart';
import 'dart:convert';
import '../utils/logger.dart';

class MongoDbConfig {
  // MongoDB connection string - UPDATE THIS WITH YOUR ACTUAL MONGODB CONNECTION STRING
  static const String connectionString =
      'mongodb://10.101.103.133:27017/smart-absence';

  static Db? _db;
  static String? _connectionString;

  static Future<void> initialize({String? connectionString}) async {
    try {
      final uri = connectionString ?? MongoDbConfig.connectionString;
      _connectionString = uri;

      // Close existing connection if any
      if (_db != null) {
        try {
          await _db!.close();
        } catch (e) {
          Logger.warning('Error closing existing connection: $e');
        }
      }

      _db = await Db.create(uri);
      await _db!.open();

      // Verify connection is open
      if (_db!.state != State.OPEN) {
        throw Exception(
            'MongoDB connection failed to open. State: ${_db!.state}');
      }

      Logger.info('MongoDB initialized successfully with state: ${_db!.state}');
    } catch (e) {
      Logger.error('Failed to initialize MongoDB: $e', error: e);
      rethrow;
    }
  }

  /// Ensures database is connected and open before use
  static Future<Db> ensureConnection() async {
    if (_db == null) {
      throw Exception(
          'MongoDB not initialized. Call MongoDbConfig.initialize() first.');
    }

    // Check if database is in wrong state and reconnect if needed
    if (_db!.state != State.OPEN) {
      Logger.warning(
          'MongoDB connection is not open. Current state: ${_db!.state}. Attempting to reconnect...');

      try {
        // Close existing connection if it exists but in wrong state
        if (_db!.state != State.CLOSED) {
          try {
            await _db!.close();
          } catch (e) {
            Logger.warning('Error closing connection in wrong state: $e');
          }
        }

        // Reconnect if we have a connection string
        if (_connectionString != null) {
          _db = Db(_connectionString!);
          await _db!.open();
          Logger.info(
              'MongoDB reconnected successfully. New state: ${_db!.state}');
        } else {
          throw Exception('Cannot reconnect: No connection string available');
        }
      } catch (e) {
        Logger.error('Failed to reconnect MongoDB: $e', error: e);
        throw Exception('MongoDB connection is not available: $e');
      }
    }

    return _db!;
  }

  static Db? get database {
    if (_db == null) {
      throw Exception(
          'MongoDB not initialized. Call MongoDbConfig.initialize() first.');
    }
    return _db;
  }

  static Future<void> close() async {
    if (_db != null) {
      try {
        await _db!.close();
        Logger.info('MongoDB connection closed');
      } catch (e) {
        Logger.warning('Error closing MongoDB connection: $e');
      } finally {
        _db = null;
        _connectionString = null;
      }
    }
  }

  // Database collection names
  static const String usersCollection = 'users';
  static const String attendanceCollection = 'attendance';
  static const String subjectsCollection = 'subjects';
  static const String schedulesCollection = 'schedules';
  static const String classesCollection = 'classes';
  static const String attendanceAnalyticsCollection = 'attendance_analytics';
  static const String attendanceReportsCollection = 'attendance_reports';
  static const String attendanceNotificationsCollection =
      'attendance_notifications';

  // Teacher-specific collections
  static const String teacherAttendanceCollection = 'teacher_attendance';
  static const String teacherClassesCollection = 'teacher_classes';
  static const String teacherAnalyticsCollection = 'teacher_analytics';
  static const String classStudentsCollection = 'class_students';

  // Schedule Analytics collections
  static const String scheduleAnalyticsCollection = 'schedule_analytics';
  static const String scheduleReportsCollection = 'schedule_reports';
  static const String scheduleUtilizationCollection = 'schedule_utilization';

  // Subject Analytics collections
  static const String subjectAnalyticsCollection = 'subject_analytics';
  static const String subjectReportsCollection = 'subject_reports';
  static const String subjectUtilizationCollection = 'subject_utilization';

  // Dashboard-specific collections
  static const String mainDashboardCacheCollection = 'main_dashboard_cache';
  static const String userStatisticsCollection = 'user_statistics';
  static const String recentActivitiesCollection = 'recent_activities';
  static const String quickStatsCollection = 'quick_stats';
  static const String upcomingSchedulesCollection = 'upcoming_schedules';
  static const String dashboardAnalyticsCollection = 'dashboard_analytics';

  // System Admin collections
  static const String systemAnalyticsCollection = 'system_analytics';
  static const String systemReportsCollection = 'system_reports';
  static const String systemNotificationsCollection = 'system_notifications';
  static const String systemAuditLogsCollection = 'system_audit_logs';
  static const String systemDashboardCollection = 'system_dashboard';

  // Error codes
  static const String userNotFound = 'user_not_found';
  static const String attendanceNotFound = 'attendance_not_found';
  static const String subjectNotFound = 'subject_not_found';
  static const String scheduleNotFound = 'schedule_not_found';
  static const String teacherNotFound = 'teacher_not_found';
  static const String studentNotFound = 'student_not_found';
  static const String classNotFound = 'class_not_found';
  static const String serverError = 'server_error';
  static const String networkError = 'network_error';
  static const String validationError = 'validation_error';
  static const String unauthorized = 'unauthorized';
  static const String forbidden = 'forbidden';
  static const String notFoundError = 'not_found';
  static const String unauthorizedError = 'unauthorized_error';

  // Helper method to hash passwords
  static String hashPassword(String password) {
    final bytes = utf8.encode(password);
    final digest = sha256.convert(bytes);
    return digest.toString();
  }

  // Helper method to generate ObjectId
  static String generateId() {
    return ObjectId().id.hexString;
  }
}
