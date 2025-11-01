class SystemDashboardEntity {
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
  final Map<String, dynamic> recentActivity;
  final Map<String, dynamic> performanceMetrics;
  final Map<String, dynamic> errorMetrics;
  final Map<String, dynamic> userActivityMetrics;
  final List<Map<String, dynamic>> topPerformingClasses;
  final List<Map<String, dynamic>> topPerformingTeachers;
  final List<Map<String, dynamic>> recentNotifications;
  final List<Map<String, dynamic>> systemAlerts;

  const SystemDashboardEntity({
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
    required this.recentActivity,
    required this.performanceMetrics,
    required this.errorMetrics,
    required this.userActivityMetrics,
    required this.topPerformingClasses,
    required this.topPerformingTeachers,
    required this.recentNotifications,
    required this.systemAlerts,
  });

  SystemDashboardEntity copyWith({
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
    Map<String, dynamic>? recentActivity,
    Map<String, dynamic>? performanceMetrics,
    Map<String, dynamic>? errorMetrics,
    Map<String, dynamic>? userActivityMetrics,
    List<Map<String, dynamic>>? topPerformingClasses,
    List<Map<String, dynamic>>? topPerformingTeachers,
    List<Map<String, dynamic>>? recentNotifications,
    List<Map<String, dynamic>>? systemAlerts,
  }) {
    return SystemDashboardEntity(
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
      recentActivity: recentActivity ?? this.recentActivity,
      performanceMetrics: performanceMetrics ?? this.performanceMetrics,
      errorMetrics: errorMetrics ?? this.errorMetrics,
      userActivityMetrics: userActivityMetrics ?? this.userActivityMetrics,
      topPerformingClasses: topPerformingClasses ?? this.topPerformingClasses,
      topPerformingTeachers:
          topPerformingTeachers ?? this.topPerformingTeachers,
      recentNotifications: recentNotifications ?? this.recentNotifications,
      systemAlerts: systemAlerts ?? this.systemAlerts,
    );
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is SystemDashboardEntity &&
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
        other.recentActivity == recentActivity &&
        other.performanceMetrics == performanceMetrics &&
        other.errorMetrics == errorMetrics &&
        other.userActivityMetrics == userActivityMetrics &&
        other.topPerformingClasses == topPerformingClasses &&
        other.topPerformingTeachers == topPerformingTeachers &&
        other.recentNotifications == recentNotifications &&
        other.systemAlerts == systemAlerts;
  }

  @override
  int get hashCode {
    return totalUsers.hashCode ^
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
        recentActivity.hashCode ^
        performanceMetrics.hashCode ^
        errorMetrics.hashCode ^
        userActivityMetrics.hashCode ^
        topPerformingClasses.hashCode ^
        topPerformingTeachers.hashCode ^
        recentNotifications.hashCode ^
        systemAlerts.hashCode;
  }

  @override
  String toString() {
    return 'SystemDashboardEntity(totalUsers: $totalUsers, totalTeachers: $totalTeachers, totalStudents: $totalStudents, totalClasses: $totalClasses, totalSubjects: $totalSubjects, totalSchedules: $totalSchedules, totalAttendanceRecords: $totalAttendanceRecords, totalAugmentationSessions: $totalAugmentationSessions, averageAttendanceRate: $averageAttendanceRate, systemUptime: $systemUptime, storageUsage: $storageUsage, totalStorageSize: $totalStorageSize, usedStorageSize: $usedStorageSize, recentActivity: $recentActivity, performanceMetrics: $performanceMetrics, errorMetrics: $errorMetrics, userActivityMetrics: $userActivityMetrics, topPerformingClasses: $topPerformingClasses, topPerformingTeachers: $topPerformingTeachers, recentNotifications: $recentNotifications, systemAlerts: $systemAlerts)';
  }
}
