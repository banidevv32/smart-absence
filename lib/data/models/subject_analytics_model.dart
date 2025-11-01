import '../../domain/entities/subject_analytics_entity.dart';

class SubjectAnalyticsModel {
  final String id;
  final String subjectId;
  final String classId;
  final String teacherId;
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

  const SubjectAnalyticsModel({
    required this.id,
    required this.subjectId,
    required this.classId,
    required this.teacherId,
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

  factory SubjectAnalyticsModel.fromJson(Map<String, dynamic> json) {
    return SubjectAnalyticsModel(
      id: json['id'] as String,
      subjectId: json['subject_id'] as String,
      classId: json['class_id'] as String,
      teacherId: json['teacher_id'] as String,
      date: DateTime.parse(json['date'] as String),
      totalSessions: json['total_sessions'] as int,
      completedSessions: json['completed_sessions'] as int,
      cancelledSessions: json['cancelled_sessions'] as int,
      rescheduledSessions: json['rescheduled_sessions'] as int,
      completionRate: (json['completion_rate'] as num).toDouble(),
      attendanceRate: (json['attendance_rate'] as num).toDouble(),
      totalStudents: json['total_students'] as int,
      presentStudents: json['present_students'] as int,
      lateStudents: json['late_students'] as int,
      absentStudents: json['absent_students'] as int,
      averageDuration: (json['average_duration'] as num).toDouble(),
      mostActiveDay: json['most_active_day'] as String,
      mostActiveTime: json['most_active_time'] as String,
      roomUtilization:
          Map<String, dynamic>.from(json['room_utilization'] as Map),
      teacherWorkload:
          Map<String, dynamic>.from(json['teacher_workload'] as Map),
      subjectPerformance:
          Map<String, dynamic>.from(json['subject_performance'] as Map),
      createdAt: DateTime.parse(json['created_at'] as String),
      updatedAt: DateTime.parse(json['updated_at'] as String),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'subject_id': subjectId,
      'class_id': classId,
      'teacher_id': teacherId,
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

  SubjectAnalyticsEntity toDomain() {
    return SubjectAnalyticsEntity(
      id: id,
      subjectId: subjectId,
      classId: classId,
      teacherId: teacherId,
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

  factory SubjectAnalyticsModel.fromDomain(SubjectAnalyticsEntity entity) {
    return SubjectAnalyticsModel(
      id: entity.id,
      subjectId: entity.subjectId,
      classId: entity.classId,
      teacherId: entity.teacherId,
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
