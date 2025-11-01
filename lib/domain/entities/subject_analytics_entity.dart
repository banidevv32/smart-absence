class SubjectAnalyticsEntity {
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

  const SubjectAnalyticsEntity({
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
}
