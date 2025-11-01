import '../../domain/entities/schedule_analytics_entity.dart';

class ScheduleAnalyticsModel {
  final String id;
  final String userId;
  final String subjectId;
  final String classId;
  final DateTime date;
  final int totalSessions;
  final int completedSessions;
  final int cancelledSessions;
  final int rescheduledSessions;
  final double completionRate;
  final double attendanceRate;
  final int totalStudents;
  final int presentStudents;
  final int lateStudents;
  final int absentStudents;
  final double averageDuration;
  final String mostActiveDay;
  final String mostActiveTime;
  final Map<String, dynamic> roomUtilization;
  final Map<String, dynamic> teacherWorkload;
  final Map<String, dynamic> subjectPerformance;
  final DateTime createdAt;
  final DateTime updatedAt;

  ScheduleAnalyticsModel({
    required this.id,
    required this.userId,
    required this.subjectId,
    required this.classId,
    required this.date,
    required this.totalSessions,
    required this.completedSessions,
    required this.cancelledSessions,
    required this.rescheduledSessions,
    required this.completionRate,
    required this.attendanceRate,
    required this.totalStudents,
    required this.presentStudents,
    required this.lateStudents,
    required this.absentStudents,
    required this.averageDuration,
    required this.mostActiveDay,
    required this.mostActiveTime,
    required this.roomUtilization,
    required this.teacherWorkload,
    required this.subjectPerformance,
    required this.createdAt,
    required this.updatedAt,
  });

  factory ScheduleAnalyticsModel.fromJson(Map<String, dynamic> json) {
    return ScheduleAnalyticsModel(
      id: json['id'],
      userId: json['user_id'],
      subjectId: json['subject_id'],
      classId: json['class_id'],
      date: DateTime.parse(json['date']),
      totalSessions: json['total_sessions'] ?? 0,
      completedSessions: json['completed_sessions'] ?? 0,
      cancelledSessions: json['cancelled_sessions'] ?? 0,
      rescheduledSessions: json['rescheduled_sessions'] ?? 0,
      completionRate: (json['completion_rate'] ?? 0.0).toDouble(),
      attendanceRate: (json['attendance_rate'] ?? 0.0).toDouble(),
      totalStudents: json['total_students'] ?? 0,
      presentStudents: json['present_students'] ?? 0,
      lateStudents: json['late_students'] ?? 0,
      absentStudents: json['absent_students'] ?? 0,
      averageDuration: (json['average_duration'] ?? 0.0).toDouble(),
      mostActiveDay: json['most_active_day'] ?? '',
      mostActiveTime: json['most_active_time'] ?? '',
      roomUtilization:
          Map<String, dynamic>.from(json['room_utilization'] ?? {}),
      teacherWorkload:
          Map<String, dynamic>.from(json['teacher_workload'] ?? {}),
      subjectPerformance:
          Map<String, dynamic>.from(json['subject_performance'] ?? {}),
      createdAt: DateTime.parse(json['created_at']),
      updatedAt: DateTime.parse(json['updated_at']),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'user_id': userId,
      'subject_id': subjectId,
      'class_id': classId,
      'date': date.toIso8601String().split('T')[0],
      'total_sessions': totalSessions,
      'completed_sessions': completedSessions,
      'cancelled_sessions': cancelledSessions,
      'rescheduled_sessions': rescheduledSessions,
      'completion_rate': completionRate,
      'attendance_rate': attendanceRate,
      'total_students': totalStudents,
      'present_students': presentStudents,
      'late_students': lateStudents,
      'absent_students': absentStudents,
      'average_duration': averageDuration,
      'most_active_day': mostActiveDay,
      'most_active_time': mostActiveTime,
      'room_utilization': roomUtilization,
      'teacher_workload': teacherWorkload,
      'subject_performance': subjectPerformance,
      'created_at': createdAt.toIso8601String(),
      'updated_at': updatedAt.toIso8601String(),
    };
  }

  ScheduleAnalyticsEntity toDomain() {
    return ScheduleAnalyticsEntity(
      id: id,
      userId: userId,
      subjectId: subjectId,
      classId: classId,
      date: date,
      totalSessions: totalSessions,
      completedSessions: completedSessions,
      cancelledSessions: cancelledSessions,
      rescheduledSessions: rescheduledSessions,
      completionRate: completionRate,
      attendanceRate: attendanceRate,
      totalStudents: totalStudents,
      presentStudents: presentStudents,
      lateStudents: lateStudents,
      absentStudents: absentStudents,
      averageDuration: averageDuration,
      mostActiveDay: mostActiveDay,
      mostActiveTime: mostActiveTime,
      roomUtilization: roomUtilization,
      teacherWorkload: teacherWorkload,
      subjectPerformance: subjectPerformance,
      createdAt: createdAt,
      updatedAt: updatedAt,
    );
  }

  factory ScheduleAnalyticsModel.fromDomain(ScheduleAnalyticsEntity entity) {
    return ScheduleAnalyticsModel(
      id: entity.id,
      userId: entity.userId,
      subjectId: entity.subjectId,
      classId: entity.classId,
      date: entity.date,
      totalSessions: entity.totalSessions,
      completedSessions: entity.completedSessions,
      cancelledSessions: entity.cancelledSessions,
      rescheduledSessions: entity.rescheduledSessions,
      completionRate: entity.completionRate,
      attendanceRate: entity.attendanceRate,
      totalStudents: entity.totalStudents,
      presentStudents: entity.presentStudents,
      lateStudents: entity.lateStudents,
      absentStudents: entity.absentStudents,
      averageDuration: entity.averageDuration,
      mostActiveDay: entity.mostActiveDay,
      mostActiveTime: entity.mostActiveTime,
      roomUtilization: entity.roomUtilization,
      teacherWorkload: entity.teacherWorkload,
      subjectPerformance: entity.subjectPerformance,
      createdAt: entity.createdAt,
      updatedAt: entity.updatedAt,
    );
  }
}
