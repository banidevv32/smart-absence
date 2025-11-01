import 'package:geolocator/geolocator.dart';
import '../../domain/failures/failure.dart';

class AttendanceValidation {
  static const double maxLocationAccuracy = 100.0; // meters
  static const double maxDistanceFromSchool = 500.0; // meters
  static const Duration maxLateTime = Duration(minutes: 15);
  static const Duration maxEarlyArrival = Duration(minutes: 30);

  // School coordinates (example - should be configurable)
  static const double schoolLatitude = -6.2088;
  static const double schoolLongitude = 106.8456;

  static ValidationResult validateAttendance({
    required double latitude,
    required double longitude,
    required double locationAccuracy,
    required DateTime checkInTime,
    required DateTime scheduleStartTime,
    String? faceId,
    Map<String, dynamic>? deviceInfo,
    String? ipAddress,
    bool isManual = false,
  }) {
    final errors = <String>[];

    // Location validation
    final locationValidation = _validateLocation(
      latitude: latitude,
      longitude: longitude,
      accuracy: locationAccuracy,
    );
    if (locationValidation != null) {
      errors.add(locationValidation);
    }

    // Time validation
    final timeValidation = _validateTime(
      checkInTime: checkInTime,
      scheduleStartTime: scheduleStartTime,
    );
    if (timeValidation != null) {
      errors.add(timeValidation);
    }

    // Security validation
    if (!isManual) {
      final securityValidation = _validateSecurity(
        faceId: faceId,
        deviceInfo: deviceInfo,
        ipAddress: ipAddress,
      );
      if (securityValidation != null) {
        errors.add(securityValidation);
      }
    }

    // Device validation
    final deviceValidation = _validateDevice(deviceInfo);
    if (deviceValidation != null) {
      errors.add(deviceValidation);
    }

    return ValidationResult(
      isValid: errors.isEmpty,
      errors: errors,
    );
  }

  static String? _validateLocation({
    required double latitude,
    required double longitude,
    required double accuracy,
  }) {
    // Check GPS accuracy
    if (accuracy > maxLocationAccuracy) {
      return 'GPS accuracy is too low. Please try again in a better location.';
    }

    // Check distance from school
    final distance = Geolocator.distanceBetween(
      schoolLatitude,
      schoolLongitude,
      latitude,
      longitude,
    );

    if (distance > maxDistanceFromSchool) {
      return 'You are too far from school. Please come closer to record attendance.';
    }

    return null;
  }

  static String? _validateTime({
    required DateTime checkInTime,
    required DateTime scheduleStartTime,
  }) {
    final timeDifference = checkInTime.difference(scheduleStartTime);

    // Check if too early
    if (timeDifference.isNegative && timeDifference.abs() > maxEarlyArrival) {
      return 'You are too early. Please wait until 30 minutes before class starts.';
    }

    // Check if too late (more than 15 minutes)
    if (timeDifference > maxLateTime) {
      return 'You are late. Please contact your teacher for manual attendance.';
    }

    return null;
  }

  static String? _validateSecurity({
    String? faceId,
    Map<String, dynamic>? deviceInfo,
    String? ipAddress,
  }) {
    // Face ID validation
    if (faceId == null || faceId.isEmpty) {
      return 'Face recognition is required for attendance. Please try again.';
    }

    // Device info validation
    if (deviceInfo == null || deviceInfo.isEmpty) {
      return 'Device information is required for security purposes.';
    }

    // IP address validation (basic check)
    if (ipAddress == null || ipAddress.isEmpty) {
      return 'IP address is required for security purposes.';
    }

    return null;
  }

  static String? _validateDevice(Map<String, dynamic>? deviceInfo) {
    if (deviceInfo == null) return null;

    // Check for required device information
    final requiredFields = ['platform', 'model', 'version'];
    for (final field in requiredFields) {
      if (!deviceInfo.containsKey(field) || deviceInfo[field] == null) {
        return 'Incomplete device information. Please try again.';
      }
    }

    // Check for suspicious device patterns
    final platform = deviceInfo['platform'] as String?;
    if (platform != 'android' && platform != 'ios') {
      return 'Unsupported device platform.';
    }

    return null;
  }

  static ValidationResult validateManualAttendance({
    required String approvedBy,
    required String reason,
    required DateTime checkInTime,
    required DateTime scheduleStartTime,
  }) {
    final errors = <String>[];

    // Check if approver is valid
    if (approvedBy.isEmpty) {
      errors.add('Approver information is required for manual attendance.');
    }

    // Check reason
    if (reason.isEmpty || reason.length < 10) {
      errors.add('Please provide a detailed reason for manual attendance.');
    }

    // Check time constraints
    final timeDifference = checkInTime.difference(scheduleStartTime);
    if (timeDifference.isNegative &&
        timeDifference.abs() > const Duration(hours: 2)) {
      errors.add(
          'Manual attendance cannot be recorded more than 2 hours before class.');
    }

    if (timeDifference > const Duration(hours: 2)) {
      errors.add(
          'Manual attendance cannot be recorded more than 2 hours after class.');
    }

    return ValidationResult(
      isValid: errors.isEmpty,
      errors: errors,
    );
  }

  static ValidationResult validateReportGeneration({
    required String reportType,
    required Map<String, dynamic> filters,
    required String generatedBy,
  }) {
    final errors = <String>[];

    // Check report type
    final validTypes = ['daily', 'weekly', 'monthly', 'semester', 'custom'];
    if (!validTypes.contains(reportType)) {
      errors.add('Invalid report type.');
    }

    // Check required filters
    if (reportType != 'custom') {
      if (!filters.containsKey('start_date') ||
          !filters.containsKey('end_date')) {
        errors
            .add('Start date and end date are required for this report type.');
      }
    }

    // Check date range
    if (filters.containsKey('start_date') && filters.containsKey('end_date')) {
      final startDate = DateTime.tryParse(filters['start_date'] as String);
      final endDate = DateTime.tryParse(filters['end_date'] as String);

      if (startDate == null || endDate == null) {
        errors.add('Invalid date format.');
      } else if (startDate.isAfter(endDate)) {
        errors.add('Start date cannot be after end date.');
      } else if (endDate.difference(startDate).inDays > 365) {
        errors.add('Date range cannot exceed 365 days.');
      }
    }

    // Check generated by
    if (generatedBy.isEmpty) {
      errors.add('Generated by information is required.');
    }

    return ValidationResult(
      isValid: errors.isEmpty,
      errors: errors,
    );
  }

  static ValidationResult validateNotificationCreation({
    required String userId,
    required String type,
    required String title,
    required String message,
  }) {
    final errors = <String>[];

    // Check user ID
    if (userId.isEmpty) {
      errors.add('User ID is required.');
    }

    // Check notification type
    final validTypes = [
      'late_warning',
      'absent_alert',
      'attendance_reminder',
      'report_ready'
    ];
    if (!validTypes.contains(type)) {
      errors.add('Invalid notification type.');
    }

    // Check title
    if (title.isEmpty || title.length < 3) {
      errors.add('Title must be at least 3 characters long.');
    }

    if (title.length > 100) {
      errors.add('Title cannot exceed 100 characters.');
    }

    // Check message
    if (message.isEmpty || message.length < 10) {
      errors.add('Message must be at least 10 characters long.');
    }

    if (message.length > 500) {
      errors.add('Message cannot exceed 500 characters.');
    }

    return ValidationResult(
      isValid: errors.isEmpty,
      errors: errors,
    );
  }

  static bool isLocationValid({
    required double latitude,
    required double longitude,
    required double accuracy,
  }) {
    return accuracy <= maxLocationAccuracy &&
        Geolocator.distanceBetween(
              schoolLatitude,
              schoolLongitude,
              latitude,
              longitude,
            ) <=
            maxDistanceFromSchool;
  }

  static bool isTimeValid({
    required DateTime checkInTime,
    required DateTime scheduleStartTime,
  }) {
    final timeDifference = checkInTime.difference(scheduleStartTime);
    return timeDifference <= maxLateTime &&
        (timeDifference.isNegative
            ? timeDifference.abs() <= maxEarlyArrival
            : true);
  }

  static String getAttendanceStatus({
    required DateTime checkInTime,
    required DateTime scheduleStartTime,
  }) {
    final timeDifference = checkInTime.difference(scheduleStartTime);

    if (timeDifference.isNegative) {
      return 'present'; // Early arrival
    } else if (timeDifference <= maxLateTime) {
      return 'present'; // On time or slightly late
    } else {
      return 'late'; // Late arrival
    }
  }
}

class ValidationResult {
  final bool isValid;
  final List<String> errors;

  const ValidationResult({
    required this.isValid,
    required this.errors,
  });

  String get errorMessage => errors.join('\n');

  bool get hasErrors => errors.isNotEmpty;

  Failure toFailure() {
    return Failure(
      message: errorMessage,
      code: 'validation_error',
      details: errors.join(', '),
    );
  }
}
