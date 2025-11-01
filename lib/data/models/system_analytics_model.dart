import '../../domain/entities/system_analytics_entity.dart';

class SystemAnalyticsModel extends SystemAnalyticsEntity {
  const SystemAnalyticsModel({
    required super.id,
    required super.date,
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
    required super.performanceMetrics,
    required super.errorMetrics,
    required super.userActivityMetrics,
    required super.createdAt,
    required super.updatedAt,
  });

  factory SystemAnalyticsModel.fromJson(Map<String, dynamic> json) {
    return SystemAnalyticsModel(
      id: json['id'] as String,
      date: DateTime.parse(json['date'] as String),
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
      performanceMetrics:
          Map<String, dynamic>.from(json['performance_metrics'] as Map),
      errorMetrics: Map<String, dynamic>.from(json['error_metrics'] as Map),
      userActivityMetrics:
          Map<String, dynamic>.from(json['user_activity_metrics'] as Map),
      createdAt: DateTime.parse(json['created_at'] as String),
      updatedAt: DateTime.parse(json['updated_at'] as String),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'date': date.toIso8601String(),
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
      'performance_metrics': performanceMetrics,
      'error_metrics': errorMetrics,
      'user_activity_metrics': userActivityMetrics,
      'created_at': createdAt.toIso8601String(),
      'updated_at': updatedAt.toIso8601String(),
    };
  }

  factory SystemAnalyticsModel.fromEntity(SystemAnalyticsEntity entity) {
    return SystemAnalyticsModel(
      id: entity.id,
      date: entity.date,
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
      performanceMetrics: entity.performanceMetrics,
      errorMetrics: entity.errorMetrics,
      userActivityMetrics: entity.userActivityMetrics,
      createdAt: entity.createdAt,
      updatedAt: entity.updatedAt,
    );
  }

  SystemAnalyticsEntity toEntity() {
    return SystemAnalyticsEntity(
      id: id,
      date: date,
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
      performanceMetrics: performanceMetrics,
      errorMetrics: errorMetrics,
      userActivityMetrics: userActivityMetrics,
      createdAt: createdAt,
      updatedAt: updatedAt,
    );
  }
}
