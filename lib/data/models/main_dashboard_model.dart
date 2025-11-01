import 'package:smart_absence/domain/entities/main_dashboard_entity.dart';
import 'package:smart_absence/domain/entities/current_active_schedule_entity.dart';

class MainDashboardModel extends MainDashboardEntity {
  const MainDashboardModel({
    required super.userId,
    required super.userName,
    required super.userRole,
    super.userPhotoUrl,
    required super.presentDays,
    required super.lateDays,
    required super.absentDays,
    required super.totalWorkingDays,
    required super.attendanceRate,
    required super.hasAttendedToday,
    super.todayAttendanceStatus,
    super.todayCheckInTime,
    super.todayCheckOutTime,
    super.currentClass,
    super.currentSubject,
    super.currentActiveSchedule,
    required super.recentActivities,
    required super.quickStats,
    required super.upcomingSchedules,
    required super.monthlyStats,
    required super.weeklyStats,
    required super.lastUpdated,
  });

  factory MainDashboardModel.fromJson(Map<String, dynamic> json) {
    return MainDashboardModel(
      userId: json['user_id'] as String,
      userName: json['user_name'] as String,
      userRole: json['user_role'] as String,
      userPhotoUrl: json['user_photo_url'] as String?,
      presentDays: json['present_days'] as int,
      lateDays: json['late_days'] as int,
      absentDays: json['absent_days'] as int,
      totalWorkingDays: json['total_working_days'] as int,
      attendanceRate: (json['attendance_rate'] as num).toDouble(),
      hasAttendedToday: json['has_attended_today'] as bool,
      todayAttendanceStatus: json['today_attendance_status'] as String?,
      todayCheckInTime: json['today_check_in_time'] != null
          ? DateTime.parse(json['today_check_in_time'] as String)
          : null,
      todayCheckOutTime: json['today_check_out_time'] != null
          ? DateTime.parse(json['today_check_out_time'] as String)
          : null,
      currentClass: json['current_class'] as String?,
      currentSubject: json['current_subject'] as String?,
      currentActiveSchedule: json['current_active_schedule'] != null
          ? CurrentActiveScheduleEntity(
              scheduleId:
                  json['current_active_schedule']['schedule_id'] as String,
              subjectId:
                  json['current_active_schedule']['subject_id'] as String,
              subjectName:
                  json['current_active_schedule']['subject_name'] as String,
              subjectCode:
                  json['current_active_schedule']['subject_code'] as String,
              classId: json['current_active_schedule']['class_id'] as String,
              className:
                  json['current_active_schedule']['class_name'] as String,
              classCode:
                  json['current_active_schedule']['class_code'] as String,
              teacherId:
                  json['current_active_schedule']['teacher_id'] as String,
              teacherName:
                  json['current_active_schedule']['teacher_name'] as String,
              dayOfWeek:
                  json['current_active_schedule']['day_of_week'] as String,
              startTime:
                  json['current_active_schedule']['start_time'] as String,
              endTime: json['current_active_schedule']['end_time'] as String,
              room: json['current_active_schedule']['room'] as String,
              type: json['current_active_schedule']['type'] as String,
              isCurrentlyActive: json['current_active_schedule']
                  ['is_currently_active'] as bool,
              status: json['current_active_schedule']['status'] as String,
              nextStartTime:
                  json['current_active_schedule']['next_start_time'] != null
                      ? DateTime.parse(json['current_active_schedule']
                          ['next_start_time'] as String)
                      : null,
              nextEndTime:
                  json['current_active_schedule']['next_end_time'] != null
                      ? DateTime.parse(json['current_active_schedule']
                          ['next_end_time'] as String)
                      : null,
              nextSubjectName: json['current_active_schedule']
                  ['next_subject_name'] as String?,
              nextClassName:
                  json['current_active_schedule']['next_class_name'] as String?,
              nextRoom: json['current_active_schedule']['next_room'] as String?,
            )
          : null,
      recentActivities: (json['recent_activities'] as List<dynamic>)
          .map((e) => RecentActivityModel.fromJson(e as Map<String, dynamic>))
          .toList(),
      quickStats: (json['quick_stats'] as List<dynamic>)
          .map((e) => QuickStatsModel.fromJson(e as Map<String, dynamic>))
          .toList(),
      upcomingSchedules: (json['upcoming_schedules'] as List<dynamic>)
          .map((e) => UpcomingScheduleModel.fromJson(e as Map<String, dynamic>))
          .toList(),
      monthlyStats: Map<String, dynamic>.from(json['monthly_stats'] as Map),
      weeklyStats: Map<String, dynamic>.from(json['weekly_stats'] as Map),
      lastUpdated: DateTime.parse(json['last_updated'] as String),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'user_id': userId,
      'user_name': userName,
      'user_role': userRole,
      'user_photo_url': userPhotoUrl,
      'present_days': presentDays,
      'late_days': lateDays,
      'absent_days': absentDays,
      'total_working_days': totalWorkingDays,
      'attendance_rate': attendanceRate,
      'has_attended_today': hasAttendedToday,
      'today_attendance_status': todayAttendanceStatus,
      'today_check_in_time': todayCheckInTime?.toIso8601String(),
      'today_check_out_time': todayCheckOutTime?.toIso8601String(),
      'current_class': currentClass,
      'current_subject': currentSubject,
      'current_active_schedule': currentActiveSchedule?.toJson(),
      'recent_activities': recentActivities
          .map((e) => (e as RecentActivityModel).toJson())
          .toList(),
      'quick_stats':
          quickStats.map((e) => (e as QuickStatsModel).toJson()).toList(),
      'upcoming_schedules': upcomingSchedules
          .map((e) => (e as UpcomingScheduleModel).toJson())
          .toList(),
      'monthly_stats': monthlyStats,
      'weekly_stats': weeklyStats,
      'last_updated': lastUpdated.toIso8601String(),
    };
  }

  MainDashboardEntity toEntity() {
    return MainDashboardEntity(
      userId: userId,
      userName: userName,
      userRole: userRole,
      userPhotoUrl: userPhotoUrl,
      presentDays: presentDays,
      lateDays: lateDays,
      absentDays: absentDays,
      totalWorkingDays: totalWorkingDays,
      attendanceRate: attendanceRate,
      hasAttendedToday: hasAttendedToday,
      todayAttendanceStatus: todayAttendanceStatus,
      todayCheckInTime: todayCheckInTime,
      todayCheckOutTime: todayCheckOutTime,
      currentClass: currentClass,
      currentSubject: currentSubject,
      currentActiveSchedule: currentActiveSchedule,
      recentActivities: recentActivities,
      quickStats: quickStats,
      upcomingSchedules: upcomingSchedules,
      monthlyStats: monthlyStats,
      weeklyStats: weeklyStats,
      lastUpdated: lastUpdated,
    );
  }
}

class RecentActivityModel extends RecentActivityEntity {
  const RecentActivityModel({
    required super.id,
    required super.type,
    required super.title,
    required super.description,
    required super.timestamp,
    required super.status,
    required super.statusColor,
    required super.icon,
    super.metadata,
  });

  factory RecentActivityModel.fromJson(Map<String, dynamic> json) {
    return RecentActivityModel(
      id: json['id'] as String,
      type: json['type'] as String,
      title: json['title'] as String,
      description: json['description'] as String,
      timestamp: DateTime.parse(json['timestamp'] as String),
      status: json['status'] as String,
      statusColor: json['status_color'] as String,
      icon: json['icon'] as String,
      metadata: json['metadata'] != null
          ? Map<String, dynamic>.from(json['metadata'] as Map)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'type': type,
      'title': title,
      'description': description,
      'timestamp': timestamp.toIso8601String(),
      'status': status,
      'status_color': statusColor,
      'icon': icon,
      'metadata': metadata,
    };
  }
}

class QuickStatsModel extends QuickStatsEntity {
  const QuickStatsModel({
    required super.id,
    required super.title,
    required super.value,
    required super.icon,
    required super.color,
    super.subtitle,
    super.metadata,
  });

  factory QuickStatsModel.fromJson(Map<String, dynamic> json) {
    return QuickStatsModel(
      id: json['id'] as String,
      title: json['title'] as String,
      value: json['value'] as String,
      icon: json['icon'] as String,
      color: json['color'] as String,
      subtitle: json['subtitle'] as String?,
      metadata: json['metadata'] != null
          ? Map<String, dynamic>.from(json['metadata'] as Map)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'value': value,
      'icon': icon,
      'color': color,
      'subtitle': subtitle,
      'metadata': metadata,
    };
  }
}

class UpcomingScheduleModel extends UpcomingScheduleEntity {
  const UpcomingScheduleModel({
    required super.id,
    required super.title,
    required super.description,
    required super.startTime,
    required super.endTime,
    required super.location,
    required super.type,
    required super.status,
    super.metadata,
  });

  factory UpcomingScheduleModel.fromJson(Map<String, dynamic> json) {
    return UpcomingScheduleModel(
      id: json['id'] as String,
      title: json['title'] as String,
      description: json['description'] as String,
      startTime: DateTime.parse(json['start_time'] as String),
      endTime: DateTime.parse(json['end_time'] as String),
      location: json['location'] as String,
      type: json['type'] as String,
      status: json['status'] as String,
      metadata: json['metadata'] != null
          ? Map<String, dynamic>.from(json['metadata'] as Map)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'start_time': startTime.toIso8601String(),
      'end_time': endTime.toIso8601String(),
      'location': location,
      'type': type,
      'status': status,
      'metadata': metadata,
    };
  }
}
