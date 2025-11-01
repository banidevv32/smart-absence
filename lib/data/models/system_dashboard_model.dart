import '../../domain/entities/system_dashboard_entity.dart';

class SystemDashboardModel extends SystemDashboardEntity {
  const SystemDashboardModel({
    required super.totalUsers,
    required super.totalTeachers,
    required super.totalStudents,
    required super.totalClasses,
    required super.totalSubjects,
    required super.totalSchedules,
    required super.totalAttendanceRecords,
    required super.totalAugmentationSessions,
    required super.averageAttendanceRate,
    required super.systemUptime,
    required super.storageUsage,
    required super.totalStorageSize,
    required super.usedStorageSize,
    required super.recentActivity,
    required super.performanceMetrics,
    required super.errorMetrics,
    required super.userActivityMetrics,
    required super.topPerformingClasses,
    required super.topPerformingTeachers,
    required super.recentNotifications,
    required super.systemAlerts,
  });

  factory SystemDashboardModel.fromJson(Map<String, dynamic> json) {
    return SystemDashboardModel(
      totalUsers: json['total_users'] as int,
      totalTeachers: json['total_teachers'] as int,
      totalStudents: json['total_students'] as int,
      totalClasses: json['total_classes'] as int,
      totalSubjects: json['total_subjects'] as int,
      totalSchedules: json['total_schedules'] as int,
      totalAttendanceRecords: json['total_attendance_records'] as int,
      totalAugmentationSessions: json['total_augmentation_sessions'] as int,
      averageAttendanceRate:
          (json['average_attendance_rate'] as num).toDouble(),
      systemUptime: (json['system_uptime'] as num).toDouble(),
      storageUsage: (json['storage_usage'] as num).toDouble(),
      totalStorageSize: json['total_storage_size'] as int,
      usedStorageSize: json['used_storage_size'] as int,
      recentActivity: Map<String, dynamic>.from(json['recent_activity'] as Map),
      performanceMetrics:
          Map<String, dynamic>.from(json['performance_metrics'] as Map),
      errorMetrics: Map<String, dynamic>.from(json['error_metrics'] as Map),
      userActivityMetrics:
          Map<String, dynamic>.from(json['user_activity_metrics'] as Map),
      topPerformingClasses: List<Map<String, dynamic>>.from(
          (json['top_performing_classes'] as List)
              .map((x) => Map<String, dynamic>.from(x as Map))),
      topPerformingTeachers: List<Map<String, dynamic>>.from(
          (json['top_performing_teachers'] as List)
              .map((x) => Map<String, dynamic>.from(x as Map))),
      recentNotifications: List<Map<String, dynamic>>.from(
          (json['recent_notifications'] as List)
              .map((x) => Map<String, dynamic>.from(x as Map))),
      systemAlerts: List<Map<String, dynamic>>.from(
          (json['system_alerts'] as List)
              .map((x) => Map<String, dynamic>.from(x as Map))),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'total_users': totalUsers,
      'total_teachers': totalTeachers,
      'total_students': totalStudents,
      'total_classes': totalClasses,
      'total_subjects': totalSubjects,
      'total_schedules': totalSchedules,
      'total_attendance_records': totalAttendanceRecords,
      'total_augmentation_sessions': totalAugmentationSessions,
      'average_attendance_rate': averageAttendanceRate,
      'system_uptime': systemUptime,
      'storage_usage': storageUsage,
      'total_storage_size': totalStorageSize,
      'used_storage_size': usedStorageSize,
      'recent_activity': recentActivity,
      'performance_metrics': performanceMetrics,
      'error_metrics': errorMetrics,
      'user_activity_metrics': userActivityMetrics,
      'top_performing_classes': topPerformingClasses,
      'top_performing_teachers': topPerformingTeachers,
      'recent_notifications': recentNotifications,
      'system_alerts': systemAlerts,
    };
  }

  factory SystemDashboardModel.fromEntity(SystemDashboardEntity entity) {
    return SystemDashboardModel(
      totalUsers: entity.totalUsers,
      totalTeachers: entity.totalTeachers,
      totalStudents: entity.totalStudents,
      totalClasses: entity.totalClasses,
      totalSubjects: entity.totalSubjects,
      totalSchedules: entity.totalSchedules,
      totalAttendanceRecords: entity.totalAttendanceRecords,
      totalAugmentationSessions: entity.totalAugmentationSessions,
      averageAttendanceRate: entity.averageAttendanceRate,
      systemUptime: entity.systemUptime,
      storageUsage: entity.storageUsage,
      totalStorageSize: entity.totalStorageSize,
      usedStorageSize: entity.usedStorageSize,
      recentActivity: entity.recentActivity,
      performanceMetrics: entity.performanceMetrics,
      errorMetrics: entity.errorMetrics,
      userActivityMetrics: entity.userActivityMetrics,
      topPerformingClasses: entity.topPerformingClasses,
      topPerformingTeachers: entity.topPerformingTeachers,
      recentNotifications: entity.recentNotifications,
      systemAlerts: entity.systemAlerts,
    );
  }

  SystemDashboardEntity toEntity() {
    return SystemDashboardEntity(
      totalUsers: totalUsers,
      totalTeachers: totalTeachers,
      totalStudents: totalStudents,
      totalClasses: totalClasses,
      totalSubjects: totalSubjects,
      totalSchedules: totalSchedules,
      totalAttendanceRecords: totalAttendanceRecords,
      totalAugmentationSessions: totalAugmentationSessions,
      averageAttendanceRate: averageAttendanceRate,
      systemUptime: systemUptime,
      storageUsage: storageUsage,
      totalStorageSize: totalStorageSize,
      usedStorageSize: usedStorageSize,
      recentActivity: recentActivity,
      performanceMetrics: performanceMetrics,
      errorMetrics: errorMetrics,
      userActivityMetrics: userActivityMetrics,
      topPerformingClasses: topPerformingClasses,
      topPerformingTeachers: topPerformingTeachers,
      recentNotifications: recentNotifications,
      systemAlerts: systemAlerts,
    );
  }
}
