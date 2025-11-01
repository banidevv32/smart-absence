class AttendanceAnalyticsEntity {
  final String id;
  final String userId;
  final String subjectId;
  final String classId;
  final DateTime date;
  final int totalSessions;
  final int presentCount;
  final int lateCount;
  final int absentCount;
  final int excusedCount;
  final double attendancePercentage;
  final DateTime createdAt;
  final DateTime updatedAt;

  const AttendanceAnalyticsEntity({
    required this.id,
    required this.userId,
    required this.subjectId,
    required this.classId,
    required this.date,
    required this.totalSessions,
    required this.presentCount,
    required this.lateCount,
    required this.absentCount,
    required this.excusedCount,
    required this.attendancePercentage,
    required this.createdAt,
    required this.updatedAt,
  });

  int get totalAttended => presentCount + lateCount;
  int get totalAbsent => absentCount + excusedCount;

  bool get isGoodAttendance => attendancePercentage >= 80.0;
  bool get isPoorAttendance => attendancePercentage < 60.0;
  bool get isWarningLevel =>
      attendancePercentage >= 60.0 && attendancePercentage < 80.0;

  double get presentPercentage =>
      totalSessions > 0 ? (presentCount / totalSessions) * 100 : 0.0;
  double get latePercentage =>
      totalSessions > 0 ? (lateCount / totalSessions) * 100 : 0.0;
  double get absentPercentage =>
      totalSessions > 0 ? (absentCount / totalSessions) * 100 : 0.0;
  double get excusedPercentage =>
      totalSessions > 0 ? (excusedCount / totalSessions) * 100 : 0.0;

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'user_id': userId,
      'subject_id': subjectId,
      'class_id': classId,
      'date': date.toIso8601String().split('T')[0], // Date only
      'total_sessions': totalSessions,
      'present_count': presentCount,
      'late_count': lateCount,
      'absent_count': absentCount,
      'excused_count': excusedCount,
      'attendance_percentage': attendancePercentage,
      'created_at': createdAt.toIso8601String(),
      'updated_at': updatedAt.toIso8601String(),
    };
  }

  factory AttendanceAnalyticsEntity.fromJson(Map<String, dynamic> json) {
    return AttendanceAnalyticsEntity(
      id: json['id'] as String,
      userId: json['user_id'] as String,
      subjectId: json['subject_id'] as String,
      classId: json['class_id'] as String,
      date: DateTime.parse(json['date'] as String),
      totalSessions: json['total_sessions'] as int,
      presentCount: json['present_count'] as int,
      lateCount: json['late_count'] as int,
      absentCount: json['absent_count'] as int,
      excusedCount: json['excused_count'] as int,
      attendancePercentage: (json['attendance_percentage'] as num).toDouble(),
      createdAt: DateTime.parse(json['created_at'] as String),
      updatedAt: DateTime.parse(json['updated_at'] as String),
    );
  }

  AttendanceAnalyticsEntity copyWith({
    String? id,
    String? userId,
    String? subjectId,
    String? classId,
    DateTime? date,
    int? totalSessions,
    int? presentCount,
    int? lateCount,
    int? absentCount,
    int? excusedCount,
    double? attendancePercentage,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return AttendanceAnalyticsEntity(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      subjectId: subjectId ?? this.subjectId,
      classId: classId ?? this.classId,
      date: date ?? this.date,
      totalSessions: totalSessions ?? this.totalSessions,
      presentCount: presentCount ?? this.presentCount,
      lateCount: lateCount ?? this.lateCount,
      absentCount: absentCount ?? this.absentCount,
      excusedCount: excusedCount ?? this.excusedCount,
      attendancePercentage: attendancePercentage ?? this.attendancePercentage,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  @override
  String toString() {
    return 'AttendanceAnalyticsEntity(id: $id, userId: $userId, subjectId: $subjectId, classId: $classId, date: $date, totalSessions: $totalSessions, presentCount: $presentCount, lateCount: $lateCount, absentCount: $absentCount, excusedCount: $excusedCount, attendancePercentage: $attendancePercentage)';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is AttendanceAnalyticsEntity &&
        other.id == id &&
        other.userId == userId &&
        other.subjectId == subjectId &&
        other.classId == classId &&
        other.date == date;
  }

  @override
  int get hashCode {
    return id.hashCode ^
        userId.hashCode ^
        subjectId.hashCode ^
        classId.hashCode ^
        date.hashCode;
  }
}
