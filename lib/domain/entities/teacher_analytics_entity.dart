class TeacherAnalyticsEntity {
  final String teacherId;
  final String period; // 'daily', 'weekly', 'monthly', 'yearly'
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

  const TeacherAnalyticsEntity({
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

  bool get isGoodPerformance => attendanceRate >= 90 && punctualityRate >= 85;
  bool get needsImprovement => attendanceRate < 80 || punctualityRate < 75;
}
