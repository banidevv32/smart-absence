class AttendanceEntity {
  final String id;
  final String userId;
  final String subjectId;
  final String scheduleId;
  final DateTime checkInTime;
  final DateTime? checkOutTime;
  final double? latitude;
  final double? longitude;
  final String status; // 'present', 'late', 'absent', 'excused'
  final String? notes;
  final String? faceId;
  final Map<String, dynamic>? deviceInfo; // Device information for security
  final String? ipAddress; // IP address for security
  final double? locationAccuracy; // GPS accuracy in meters
  final bool isManual; // Manual attendance entry by teacher
  final String? approvedBy; // Who approved manual entry
  final DateTime createdAt;
  final DateTime updatedAt;

  const AttendanceEntity({
    required this.id,
    required this.userId,
    required this.subjectId,
    required this.scheduleId,
    required this.checkInTime,
    this.checkOutTime,
    this.latitude,
    this.longitude,
    required this.status,
    this.notes,
    this.faceId,
    this.deviceInfo,
    this.ipAddress,
    this.locationAccuracy,
    this.isManual = false,
    this.approvedBy,
    required this.createdAt,
    required this.updatedAt,
  });

  bool get isPresent => status == 'present';
  bool get isLate => status == 'late';
  bool get isAbsent => status == 'absent';
  bool get isExcused => status == 'excused';

  Duration? get duration {
    if (checkOutTime != null) {
      return checkOutTime!.difference(checkInTime);
    }
    return null;
  }

  bool get isLocationValid =>
      latitude != null &&
      longitude != null &&
      locationAccuracy != null &&
      locationAccuracy! <= 100; // Within 100 meters accuracy

  bool get isSecureEntry => faceId != null && !isManual && isLocationValid;

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'user_id': userId,
      'subject_id': subjectId,
      'schedule_id': scheduleId,
      'check_in_time': checkInTime.toIso8601String(),
      'check_out_time': checkOutTime?.toIso8601String(),
      'latitude': latitude,
      'longitude': longitude,
      'status': status,
      'notes': notes,
      'face_id': faceId,
      'device_info': deviceInfo,
      'ip_address': ipAddress,
      'location_accuracy': locationAccuracy,
      'is_manual': isManual,
      'approved_by': approvedBy,
      'created_at': createdAt.toIso8601String(),
      'updated_at': updatedAt.toIso8601String(),
    };
  }

  factory AttendanceEntity.fromJson(Map<String, dynamic> json) {
    return AttendanceEntity(
      id: json['id'] as String,
      userId: json['user_id'] as String,
      subjectId: json['subject_id'] as String,
      scheduleId: json['schedule_id'] as String,
      checkInTime: DateTime.parse(json['check_in_time'] as String),
      checkOutTime: json['check_out_time'] != null
          ? DateTime.parse(json['check_out_time'] as String)
          : null,
      latitude: json['latitude'] != null
          ? (json['latitude'] as num).toDouble()
          : null,
      longitude: json['longitude'] != null
          ? (json['longitude'] as num).toDouble()
          : null,
      status: json['status'] as String,
      notes: json['notes'] as String?,
      faceId: json['face_id'] as String?,
      deviceInfo: json['device_info'] != null
          ? Map<String, dynamic>.from(json['device_info'] as Map)
          : null,
      ipAddress: json['ip_address'] as String?,
      locationAccuracy: json['location_accuracy'] != null
          ? (json['location_accuracy'] as num).toDouble()
          : null,
      isManual: json['is_manual'] as bool? ?? false,
      approvedBy: json['approved_by'] as String?,
      createdAt: DateTime.parse(json['created_at'] as String),
      updatedAt: DateTime.parse(json['updated_at'] as String),
    );
  }
}
