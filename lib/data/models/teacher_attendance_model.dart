import '../../domain/entities/teacher_attendance_entity.dart';

class TeacherAttendanceModel {
  final String id;
  final String teacherId;
  final DateTime checkInTime;
  final DateTime? checkOutTime;
  final double? latitude;
  final double? longitude;
  final String status;
  final String? notes;
  final String? faceId;
  final Map<String, dynamic>? deviceInfo;
  final String? locationName;
  final DateTime createdAt;
  final DateTime updatedAt;

  const TeacherAttendanceModel({
    required this.id,
    required this.teacherId,
    required this.checkInTime,
    this.checkOutTime,
    this.latitude,
    this.longitude,
    required this.status,
    this.notes,
    this.faceId,
    this.deviceInfo,
    this.locationName,
    required this.createdAt,
    required this.updatedAt,
  });

  factory TeacherAttendanceModel.fromJson(Map<String, dynamic> json) {
    return TeacherAttendanceModel(
      id: json['id'] as String,
      teacherId: json['teacher_id'] as String,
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
      deviceInfo: json['device_info'] as Map<String, dynamic>?,
      locationName: json['location_name'] as String?,
      createdAt: DateTime.parse(json['created_at'] as String),
      updatedAt: DateTime.parse(json['updated_at'] as String),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'teacher_id': teacherId,
      'check_in_time': checkInTime.toIso8601String(),
      'check_out_time': checkOutTime?.toIso8601String(),
      'latitude': latitude,
      'longitude': longitude,
      'status': status,
      'notes': notes,
      'face_id': faceId,
      'device_info': deviceInfo,
      'location_name': locationName,
      'created_at': createdAt.toIso8601String(),
      'updated_at': updatedAt.toIso8601String(),
    };
  }

  TeacherAttendanceEntity toDomain() {
    return TeacherAttendanceEntity(
      id: id,
      teacherId: teacherId,
      checkInTime: checkInTime,
      checkOutTime: checkOutTime,
      latitude: latitude,
      longitude: longitude,
      status: status,
      notes: notes,
      faceId: faceId,
      deviceInfo: deviceInfo,
      locationName: locationName,
      createdAt: createdAt,
      updatedAt: updatedAt,
    );
  }

  factory TeacherAttendanceModel.fromDomain(TeacherAttendanceEntity entity) {
    return TeacherAttendanceModel(
      id: entity.id,
      teacherId: entity.teacherId,
      checkInTime: entity.checkInTime,
      checkOutTime: entity.checkOutTime,
      latitude: entity.latitude,
      longitude: entity.longitude,
      status: entity.status,
      notes: entity.notes,
      faceId: entity.faceId,
      deviceInfo: entity.deviceInfo,
      locationName: entity.locationName,
      createdAt: entity.createdAt,
      updatedAt: entity.updatedAt,
    );
  }
}
