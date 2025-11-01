import '../../domain/entities/teacher_analytics_entity.dart';

class TeacherAnalyticsModel {
  final String teacherId;
  final String period;
  final DateTime startDate;
  final DateTime endDate;
  final int totalDays;
  final int presentDays;
  final int lateDays;
  final int absentDays;
  final int excusedDays;
  final double attendanceRate;
  final double punctualityRate;
  final Duration averageWorkingHours;
  final int totalClasses;
  final int completedClasses;
  final double classCompletionRate;
  final int totalStudents;
  final int activeStudents;
  final double studentEngagementRate;
  final Map<String, dynamic>? performanceMetrics;
  final DateTime createdAt;
  final DateTime updatedAt;

  const TeacherAnalyticsModel({
    required this.teacherId,
    required this.period,
    required this.startDate,
    required this.endDate,
    required this.totalDays,
    required this.presentDays,
    required this.lateDays,
    required this.absentDays,
    required this.excusedDays,
    required this.attendanceRate,
    required this.punctualityRate,
    required this.averageWorkingHours,
    required this.totalClasses,
    required this.completedClasses,
    required this.classCompletionRate,
    required this.totalStudents,
    required this.activeStudents,
    required this.studentEngagementRate,
    this.performanceMetrics,
    required this.createdAt,
    required this.updatedAt,
  });

  factory TeacherAnalyticsModel.fromJson(Map<String, dynamic> json) {
    return TeacherAnalyticsModel(
      teacherId: json['teacher_id'] as String,
      period: json['period'] as String,
      startDate: DateTime.parse(json['start_date'] as String),
      endDate: DateTime.parse(json['end_date'] as String),
      totalDays: json['total_days'] as int,
      presentDays: json['present_days'] as int,
      lateDays: json['late_days'] as int,
      absentDays: json['absent_days'] as int,
      excusedDays: json['excused_days'] as int,
      attendanceRate: (json['attendance_rate'] as num).toDouble(),
      punctualityRate: (json['punctuality_rate'] as num).toDouble(),
      averageWorkingHours: Duration(
        hours: (json['average_working_hours'] as num).toInt(),
        minutes: ((json['average_working_hours'] as num) * 60 % 60).toInt(),
      ),
      totalClasses: json['total_classes'] as int,
      completedClasses: json['completed_classes'] as int,
      classCompletionRate: (json['class_completion_rate'] as num).toDouble(),
      totalStudents: json['total_students'] as int,
      activeStudents: json['active_students'] as int,
      studentEngagementRate:
          (json['student_engagement_rate'] as num).toDouble(),
      performanceMetrics: json['performance_metrics'] as Map<String, dynamic>?,
      createdAt: DateTime.parse(json['created_at'] as String),
      updatedAt: DateTime.parse(json['updated_at'] as String),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'teacher_id': teacherId,
      'period': period,
      'start_date': startDate.toIso8601String(),
      'end_date': endDate.toIso8601String(),
      'total_days': totalDays,
      'present_days': presentDays,
      'late_days': lateDays,
      'absent_days': absentDays,
      'excused_days': excusedDays,
      'attendance_rate': attendanceRate,
      'punctuality_rate': punctualityRate,
      'average_working_hours': averageWorkingHours.inMinutes / 60.0,
      'total_classes': totalClasses,
      'completed_classes': completedClasses,
      'class_completion_rate': classCompletionRate,
      'total_students': totalStudents,
      'active_students': activeStudents,
      'student_engagement_rate': studentEngagementRate,
      'performance_metrics': performanceMetrics,
      'created_at': createdAt.toIso8601String(),
      'updated_at': updatedAt.toIso8601String(),
    };
  }

  TeacherAnalyticsEntity toDomain() {
    return TeacherAnalyticsEntity(
      teacherId: teacherId,
      period: period,
      startDate: startDate,
      endDate: endDate,
      totalDays: totalDays,
      presentDays: presentDays,
      lateDays: lateDays,
      absentDays: absentDays,
      excusedDays: excusedDays,
      attendanceRate: attendanceRate,
      punctualityRate: punctualityRate,
      averageWorkingHours: averageWorkingHours,
      totalClasses: totalClasses,
      completedClasses: completedClasses,
      classCompletionRate: classCompletionRate,
      totalStudents: totalStudents,
      activeStudents: activeStudents,
      studentEngagementRate: studentEngagementRate,
      performanceMetrics: performanceMetrics,
      createdAt: createdAt,
      updatedAt: updatedAt,
    );
  }

  factory TeacherAnalyticsModel.fromDomain(TeacherAnalyticsEntity entity) {
    return TeacherAnalyticsModel(
      teacherId: entity.teacherId,
      period: entity.period,
      startDate: entity.startDate,
      endDate: entity.endDate,
      totalDays: entity.totalDays,
      presentDays: entity.presentDays,
      lateDays: entity.lateDays,
      absentDays: entity.absentDays,
      excusedDays: entity.excusedDays,
      attendanceRate: entity.attendanceRate,
      punctualityRate: entity.punctualityRate,
      averageWorkingHours: entity.averageWorkingHours,
      totalClasses: entity.totalClasses,
      completedClasses: entity.completedClasses,
      classCompletionRate: entity.classCompletionRate,
      totalStudents: entity.totalStudents,
      activeStudents: entity.activeStudents,
      studentEngagementRate: entity.studentEngagementRate,
      performanceMetrics: entity.performanceMetrics,
      createdAt: entity.createdAt,
      updatedAt: entity.updatedAt,
    );
  }
}
