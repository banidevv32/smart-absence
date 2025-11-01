import '../../domain/entities/attendance_analytics_entity.dart';

class AttendanceAnalyticsModel {
  final String id;
  final String userId;
  final String subjectId;
  final String classId;
  final DateTime date;
  final int totalSessions;
  final int presentCount;
  final int lateCount;
  final int absentCount;
  final int excusedCount;
  final double attendancePercentage;
  final DateTime createdAt;
  final DateTime updatedAt;

  const AttendanceAnalyticsModel({
    required this.id,
    required this.userId,
    required this.subjectId,
    required this.classId,
    required this.date,
    required this.totalSessions,
    required this.presentCount,
    required this.lateCount,
    required this.absentCount,
    required this.excusedCount,
    required this.attendancePercentage,
    required this.createdAt,
    required this.updatedAt,
  });

  factory AttendanceAnalyticsModel.fromJson(Map<String, dynamic> json) {
    return AttendanceAnalyticsModel(
      id: json['id'] as String,
      userId: json['user_id'] as String,
      subjectId: json['subject_id'] as String,
      classId: json['class_id'] as String,
      date: DateTime.parse(json['date'] as String),
      totalSessions: json['total_sessions'] as int,
      presentCount: json['present_count'] as int,
      lateCount: json['late_count'] as int,
      absentCount: json['absent_count'] as int,
      excusedCount: json['excused_count'] as int,
      attendancePercentage: (json['attendance_percentage'] as num).toDouble(),
      createdAt: DateTime.parse(json['created_at'] as String),
      updatedAt: DateTime.parse(json['updated_at'] as String),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'user_id': userId,
      'subject_id': subjectId,
      'class_id': classId,
      'date': date.toIso8601String().split('T')[0], // Date only
      'total_sessions': totalSessions,
      'present_count': presentCount,
      'late_count': lateCount,
      'absent_count': absentCount,
      'excused_count': excusedCount,
      'attendance_percentage': attendancePercentage,
      'created_at': createdAt.toIso8601String(),
      'updated_at': updatedAt.toIso8601String(),
    };
  }

  AttendanceAnalyticsEntity toDomain() {
    return AttendanceAnalyticsEntity(
      id: id,
      userId: userId,
      subjectId: subjectId,
      classId: classId,
      date: date,
      totalSessions: totalSessions,
      presentCount: presentCount,
      lateCount: lateCount,
      absentCount: absentCount,
      excusedCount: excusedCount,
      attendancePercentage: attendancePercentage,
      createdAt: createdAt,
      updatedAt: updatedAt,
    );
  }

  factory AttendanceAnalyticsModel.fromDomain(
      AttendanceAnalyticsEntity entity) {
    return AttendanceAnalyticsModel(
      id: entity.id,
      userId: entity.userId,
      subjectId: entity.subjectId,
      classId: entity.classId,
      date: entity.date,
      totalSessions: entity.totalSessions,
      presentCount: entity.presentCount,
      lateCount: entity.lateCount,
      absentCount: entity.absentCount,
      excusedCount: entity.excusedCount,
      attendancePercentage: entity.attendancePercentage,
      createdAt: entity.createdAt,
      updatedAt: entity.updatedAt,
    );
  }
}
