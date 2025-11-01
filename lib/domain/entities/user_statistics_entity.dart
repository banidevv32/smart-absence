class UserStatisticsEntity {
  final String userId;
  final DateTime date;
  final int presentDays;
  final int lateDays;
  final int absentDays;
  final int totalWorkingDays;
  final double attendanceRate;
  final double punctualityRate;
  final int consecutivePresentDays;
  final int consecutiveAbsentDays;
  final String mostFrequentAbsenceReason;
  final String mostFrequentLateReason;
  final Map<String, int>
      dailyAttendance; // date -> status (0: absent, 1: present, 2: late)
  final Map<String, int> hourlyAttendance; // hour -> count
  final Map<String, int> weeklyAttendance; // day -> count
  final Map<String, int> monthlyAttendance; // month -> count
  final List<String> improvementAreas;
  final List<String> strengths;
  final DateTime createdAt;
  final DateTime updatedAt;

  const UserStatisticsEntity({
    required this.userId,
    required this.date,
    required this.presentDays,
    required this.lateDays,
    required this.absentDays,
    required this.totalWorkingDays,
    required this.attendanceRate,
    required this.punctualityRate,
    required this.consecutivePresentDays,
    required this.consecutiveAbsentDays,
    required this.mostFrequentAbsenceReason,
    required this.mostFrequentLateReason,
    required this.dailyAttendance,
    required this.hourlyAttendance,
    required this.weeklyAttendance,
    required this.monthlyAttendance,
    required this.improvementAreas,
    required this.strengths,
    required this.createdAt,
    required this.updatedAt,
  });

  UserStatisticsEntity copyWith({
    String? userId,
    DateTime? date,
    int? presentDays,
    int? lateDays,
    int? absentDays,
    int? totalWorkingDays,
    double? attendanceRate,
    double? punctualityRate,
    int? consecutivePresentDays,
    int? consecutiveAbsentDays,
    String? mostFrequentAbsenceReason,
    String? mostFrequentLateReason,
    Map<String, int>? dailyAttendance,
    Map<String, int>? hourlyAttendance,
    Map<String, int>? weeklyAttendance,
    Map<String, int>? monthlyAttendance,
    List<String>? improvementAreas,
    List<String>? strengths,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return UserStatisticsEntity(
      userId: userId ?? this.userId,
      date: date ?? this.date,
      presentDays: presentDays ?? this.presentDays,
      lateDays: lateDays ?? this.lateDays,
      absentDays: absentDays ?? this.absentDays,
      totalWorkingDays: totalWorkingDays ?? this.totalWorkingDays,
      attendanceRate: attendanceRate ?? this.attendanceRate,
      punctualityRate: punctualityRate ?? this.punctualityRate,
      consecutivePresentDays:
          consecutivePresentDays ?? this.consecutivePresentDays,
      consecutiveAbsentDays:
          consecutiveAbsentDays ?? this.consecutiveAbsentDays,
      mostFrequentAbsenceReason:
          mostFrequentAbsenceReason ?? this.mostFrequentAbsenceReason,
      mostFrequentLateReason:
          mostFrequentLateReason ?? this.mostFrequentLateReason,
      dailyAttendance: dailyAttendance ?? this.dailyAttendance,
      hourlyAttendance: hourlyAttendance ?? this.hourlyAttendance,
      weeklyAttendance: weeklyAttendance ?? this.weeklyAttendance,
      monthlyAttendance: monthlyAttendance ?? this.monthlyAttendance,
      improvementAreas: improvementAreas ?? this.improvementAreas,
      strengths: strengths ?? this.strengths,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  double get latePercentage {
    if (totalWorkingDays == 0) return 0.0;
    return (lateDays / totalWorkingDays) * 100;
  }

  double get absentPercentage {
    if (totalWorkingDays == 0) return 0.0;
    return (absentDays / totalWorkingDays) * 100;
  }

  bool get isExcellentAttendance {
    return attendanceRate >= 95.0 && punctualityRate >= 90.0;
  }

  bool get isGoodAttendance {
    return attendanceRate >= 85.0 && punctualityRate >= 80.0;
  }

  bool get needsImprovement {
    return attendanceRate < 70.0 || punctualityRate < 70.0;
  }

  bool get isAtRisk {
    return attendanceRate < 60.0 || consecutiveAbsentDays >= 3;
  }

  String get attendanceGrade {
    if (isExcellentAttendance) return 'A+';
    if (isGoodAttendance) return 'A';
    if (attendanceRate >= 80.0) return 'B';
    if (attendanceRate >= 70.0) return 'C';
    if (attendanceRate >= 60.0) return 'D';
    return 'F';
  }

  String get performanceLevel {
    if (isExcellentAttendance) return 'Excellent';
    if (isGoodAttendance) return 'Good';
    if (attendanceRate >= 80.0) return 'Satisfactory';
    if (attendanceRate >= 70.0) return 'Needs Improvement';
    return 'At Risk';
  }
}
