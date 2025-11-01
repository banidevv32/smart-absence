import '../../domain/entities/attendance_entity.dart';

class AttendanceModel {
  final String id;
  final String userId;
  final String subjectId;
  final String scheduleId;
  final DateTime checkInTime;
  final DateTime? checkOutTime;
  final double? latitude;
  final double? longitude;
  final String status;
  final String? notes;
  final String? faceId;
  final Map<String, dynamic>? deviceInfo;
  final String? ipAddress;
  final double? locationAccuracy;
  final bool isManual;
  final String? approvedBy;
  final DateTime createdAt;
  final DateTime updatedAt;

  const AttendanceModel({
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

  factory AttendanceModel.fromJson(Map<String, dynamic> json) {
    return AttendanceModel(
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

  AttendanceEntity toDomain() {
    return AttendanceEntity(
      id: id,
      userId: userId,
      subjectId: subjectId,
      scheduleId: scheduleId,
      checkInTime: checkInTime,
      checkOutTime: checkOutTime,
      latitude: latitude,
      longitude: longitude,
      status: status,
      notes: notes,
      faceId: faceId,
      deviceInfo: deviceInfo,
      ipAddress: ipAddress,
      locationAccuracy: locationAccuracy,
      isManual: isManual,
      approvedBy: approvedBy,
      createdAt: createdAt,
      updatedAt: updatedAt,
    );
  }

  factory AttendanceModel.fromDomain(AttendanceEntity entity) {
    return AttendanceModel(
      id: entity.id,
      userId: entity.userId,
      subjectId: entity.subjectId,
      scheduleId: entity.scheduleId,
      checkInTime: entity.checkInTime,
      checkOutTime: entity.checkOutTime,
      latitude: entity.latitude,
      longitude: entity.longitude,
      status: entity.status,
      notes: entity.notes,
      faceId: entity.faceId,
      deviceInfo: entity.deviceInfo,
      ipAddress: entity.ipAddress,
      locationAccuracy: entity.locationAccuracy,
      isManual: entity.isManual,
      approvedBy: entity.approvedBy,
      createdAt: entity.createdAt,
      updatedAt: entity.updatedAt,
    );
  }
}
