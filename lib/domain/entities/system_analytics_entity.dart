class SystemAnalyticsEntity {
  final String id;
  final DateTime date;
  final int totalUsers;
  final int totalTeachers;
  final int totalStudents;
  final int totalClasses;
  final int totalSubjects;
  final int totalSchedules;
  final int totalAttendanceRecords;
  final int totalAugmentationSessions;
  final double averageAttendanceRate;
  final double systemUptime;
  final double storageUsage;
  final int totalStorageSize;
  final int usedStorageSize;
  final Map<String, dynamic> performanceMetrics;
  final Map<String, dynamic> errorMetrics;
  final Map<String, dynamic> userActivityMetrics;
  final DateTime createdAt;
  final DateTime updatedAt;

  const SystemAnalyticsEntity({
    required this.id,
    required this.date,
    required this.totalUsers,
    required this.totalTeachers,
    required this.totalStudents,
    required this.totalClasses,
    required this.totalSubjects,
    required this.totalSchedules,
    required this.totalAttendanceRecords,
    required this.totalAugmentationSessions,
    required this.averageAttendanceRate,
    required this.systemUptime,
    required this.storageUsage,
    required this.totalStorageSize,
    required this.usedStorageSize,
    required this.performanceMetrics,
    required this.errorMetrics,
    required this.userActivityMetrics,
    required this.createdAt,
    required this.updatedAt,
  });

  SystemAnalyticsEntity copyWith({
    String? id,
    DateTime? date,
    int? totalUsers,
    int? totalTeachers,
    int? totalStudents,
    int? totalClasses,
    int? totalSubjects,
    int? totalSchedules,
    int? totalAttendanceRecords,
    int? totalAugmentationSessions,
    double? averageAttendanceRate,
    double? systemUptime,
    double? storageUsage,
    int? totalStorageSize,
    int? usedStorageSize,
    Map<String, dynamic>? performanceMetrics,
    Map<String, dynamic>? errorMetrics,
    Map<String, dynamic>? userActivityMetrics,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return SystemAnalyticsEntity(
      id: id ?? this.id,
      date: date ?? this.date,
      totalUsers: totalUsers ?? this.totalUsers,
      totalTeachers: totalTeachers ?? this.totalTeachers,
      totalStudents: totalStudents ?? this.totalStudents,
      totalClasses: totalClasses ?? this.totalClasses,
      totalSubjects: totalSubjects ?? this.totalSubjects,
      totalSchedules: totalSchedules ?? this.totalSchedules,
      totalAttendanceRecords:
          totalAttendanceRecords ?? this.totalAttendanceRecords,
      totalAugmentationSessions:
          totalAugmentationSessions ?? this.totalAugmentationSessions,
      averageAttendanceRate:
          averageAttendanceRate ?? this.averageAttendanceRate,
      systemUptime: systemUptime ?? this.systemUptime,
      storageUsage: storageUsage ?? this.storageUsage,
      totalStorageSize: totalStorageSize ?? this.totalStorageSize,
      usedStorageSize: usedStorageSize ?? this.usedStorageSize,
      performanceMetrics: performanceMetrics ?? this.performanceMetrics,
      errorMetrics: errorMetrics ?? this.errorMetrics,
      userActivityMetrics: userActivityMetrics ?? this.userActivityMetrics,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is SystemAnalyticsEntity &&
        other.id == id &&
        other.date == date &&
        other.totalUsers == totalUsers &&
        other.totalTeachers == totalTeachers &&
        other.totalStudents == totalStudents &&
        other.totalClasses == totalClasses &&
        other.totalSubjects == totalSubjects &&
        other.totalSchedules == totalSchedules &&
        other.totalAttendanceRecords == totalAttendanceRecords &&
        other.totalAugmentationSessions == totalAugmentationSessions &&
        other.averageAttendanceRate == averageAttendanceRate &&
        other.systemUptime == systemUptime &&
        other.storageUsage == storageUsage &&
        other.totalStorageSize == totalStorageSize &&
        other.usedStorageSize == usedStorageSize &&
        other.performanceMetrics == performanceMetrics &&
        other.errorMetrics == errorMetrics &&
        other.userActivityMetrics == userActivityMetrics &&
        other.createdAt == createdAt &&
        other.updatedAt == updatedAt;
  }

  @override
  int get hashCode {
    return id.hashCode ^
        date.hashCode ^
        totalUsers.hashCode ^
        totalTeachers.hashCode ^
        totalStudents.hashCode ^
        totalClasses.hashCode ^
        totalSubjects.hashCode ^
        totalSchedules.hashCode ^
        totalAttendanceRecords.hashCode ^
        totalAugmentationSessions.hashCode ^
        averageAttendanceRate.hashCode ^
        systemUptime.hashCode ^
        storageUsage.hashCode ^
        totalStorageSize.hashCode ^
        usedStorageSize.hashCode ^
        performanceMetrics.hashCode ^
        errorMetrics.hashCode ^
        userActivityMetrics.hashCode ^
        createdAt.hashCode ^
        updatedAt.hashCode;
  }

  @override
  String toString() {
    return 'SystemAnalyticsEntity(id: $id, date: $date, totalUsers: $totalUsers, totalTeachers: $totalTeachers, totalStudents: $totalStudents, totalClasses: $totalClasses, totalSubjects: $totalSubjects, totalSchedules: $totalSchedules, totalAttendanceRecords: $totalAttendanceRecords, totalAugmentationSessions: $totalAugmentationSessions, averageAttendanceRate: $averageAttendanceRate, systemUptime: $systemUptime, storageUsage: $storageUsage, totalStorageSize: $totalStorageSize, usedStorageSize: $usedStorageSize, performanceMetrics: $performanceMetrics, errorMetrics: $errorMetrics, userActivityMetrics: $userActivityMetrics, createdAt: $createdAt, updatedAt: $updatedAt)';
  }
}
