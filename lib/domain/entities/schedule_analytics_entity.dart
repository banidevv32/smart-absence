class ScheduleAnalyticsEntity {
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

  const ScheduleAnalyticsEntity({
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

  double get attendancePercentage {
    if (totalStudents == 0) return 0.0;
    return (presentStudents / totalStudents) * 100;
  }

  double get latePercentage {
    if (totalStudents == 0) return 0.0;
    return (lateStudents / totalStudents) * 100;
  }

  double get absentPercentage {
    if (totalStudents == 0) return 0.0;
    return (absentStudents / totalStudents) * 100;
  }

  bool get isHighPerformance {
    return completionRate >= 90.0 && attendanceRate >= 85.0;
  }

  bool get needsAttention {
    return completionRate < 70.0 || attendanceRate < 70.0;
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
}
