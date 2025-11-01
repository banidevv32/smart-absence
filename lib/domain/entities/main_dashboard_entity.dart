import 'current_active_schedule_entity.dart';

class MainDashboardEntity {
  final String userId;
  final String userName;
  final String userRole;
  final String? userPhotoUrl;
  final int presentDays;
  final int lateDays;
  final int absentDays;
  final int totalWorkingDays;
  final double attendanceRate;
  final bool hasAttendedToday;
  final String? todayAttendanceStatus;
  final DateTime? todayCheckInTime;
  final DateTime? todayCheckOutTime;
  final String? currentClass;
  final String? currentSubject;
  final CurrentActiveScheduleEntity? currentActiveSchedule;
  final List<RecentActivityEntity> recentActivities;
  final List<QuickStatsEntity> quickStats;
  final List<UpcomingScheduleEntity> upcomingSchedules;
  final Map<String, dynamic> monthlyStats;
  final Map<String, dynamic> weeklyStats;
  final DateTime lastUpdated;

  const MainDashboardEntity({
    required this.userId,
    required this.userName,
    required this.userRole,
    this.userPhotoUrl,
    required this.presentDays,
    required this.lateDays,
    required this.absentDays,
    required this.totalWorkingDays,
    required this.attendanceRate,
    required this.hasAttendedToday,
    this.todayAttendanceStatus,
    this.todayCheckInTime,
    this.todayCheckOutTime,
    this.currentClass,
    this.currentSubject,
    this.currentActiveSchedule,
    required this.recentActivities,
    required this.quickStats,
    required this.upcomingSchedules,
    required this.monthlyStats,
    required this.weeklyStats,
    required this.lastUpdated,
  });

  MainDashboardEntity copyWith({
    String? userId,
    String? userName,
    String? userRole,
    String? userPhotoUrl,
    int? presentDays,
    int? lateDays,
    int? absentDays,
    int? totalWorkingDays,
    double? attendanceRate,
    bool? hasAttendedToday,
    String? todayAttendanceStatus,
    DateTime? todayCheckInTime,
    DateTime? todayCheckOutTime,
    String? currentClass,
    String? currentSubject,
    CurrentActiveScheduleEntity? currentActiveSchedule,
    List<RecentActivityEntity>? recentActivities,
    List<QuickStatsEntity>? quickStats,
    List<UpcomingScheduleEntity>? upcomingSchedules,
    Map<String, dynamic>? monthlyStats,
    Map<String, dynamic>? weeklyStats,
    DateTime? lastUpdated,
  }) {
    return MainDashboardEntity(
      userId: userId ?? this.userId,
      userName: userName ?? this.userName,
      userRole: userRole ?? this.userRole,
      userPhotoUrl: userPhotoUrl ?? this.userPhotoUrl,
      presentDays: presentDays ?? this.presentDays,
      lateDays: lateDays ?? this.lateDays,
      absentDays: absentDays ?? this.absentDays,
      totalWorkingDays: totalWorkingDays ?? this.totalWorkingDays,
      attendanceRate: attendanceRate ?? this.attendanceRate,
      hasAttendedToday: hasAttendedToday ?? this.hasAttendedToday,
      todayAttendanceStatus:
          todayAttendanceStatus ?? this.todayAttendanceStatus,
      todayCheckInTime: todayCheckInTime ?? this.todayCheckInTime,
      todayCheckOutTime: todayCheckOutTime ?? this.todayCheckOutTime,
      currentClass: currentClass ?? this.currentClass,
      currentSubject: currentSubject ?? this.currentSubject,
      currentActiveSchedule:
          currentActiveSchedule ?? this.currentActiveSchedule,
      recentActivities: recentActivities ?? this.recentActivities,
      quickStats: quickStats ?? this.quickStats,
      upcomingSchedules: upcomingSchedules ?? this.upcomingSchedules,
      monthlyStats: monthlyStats ?? this.monthlyStats,
      weeklyStats: weeklyStats ?? this.weeklyStats,
      lastUpdated: lastUpdated ?? this.lastUpdated,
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

  bool get isGoodAttendance {
    return attendanceRate >= 85.0;
  }

  bool get needsImprovement {
    return attendanceRate < 70.0;
  }

  String get attendanceStatus {
    if (hasAttendedToday) {
      return todayAttendanceStatus ?? 'Present';
    }
    return 'Not Attended';
  }
}

class RecentActivityEntity {
  final String id;
  final String type; // 'check_in', 'check_out', 'late', 'absent'
  final String title;
  final String description;
  final DateTime timestamp;
  final String status;
  final String statusColor;
  final String icon;
  final Map<String, dynamic>? metadata;

  const RecentActivityEntity({
    required this.id,
    required this.type,
    required this.title,
    required this.description,
    required this.timestamp,
    required this.status,
    required this.statusColor,
    required this.icon,
    this.metadata,
  });
}

class QuickStatsEntity {
  final String id;
  final String title;
  final String value;
  final String icon;
  final String color;
  final String? subtitle;
  final Map<String, dynamic>? metadata;

  const QuickStatsEntity({
    required this.id,
    required this.title,
    required this.value,
    required this.icon,
    required this.color,
    this.subtitle,
    this.metadata,
  });
}

class UpcomingScheduleEntity {
  final String id;
  final String title;
  final String description;
  final DateTime startTime;
  final DateTime endTime;
  final String location;
  final String type; // 'class', 'meeting', 'exam'
  final String status; // 'upcoming', 'ongoing', 'completed'
  final Map<String, dynamic>? metadata;

  const UpcomingScheduleEntity({
    required this.id,
    required this.title,
    required this.description,
    required this.startTime,
    required this.endTime,
    required this.location,
    required this.type,
    required this.status,
    this.metadata,
  });

  bool get isToday {
    final now = DateTime.now();
    return startTime.year == now.year &&
        startTime.month == now.month &&
        startTime.day == now.day;
  }

  bool get isUpcoming {
    return startTime.isAfter(DateTime.now());
  }

  Duration get timeUntilStart {
    return startTime.difference(DateTime.now());
  }
}
