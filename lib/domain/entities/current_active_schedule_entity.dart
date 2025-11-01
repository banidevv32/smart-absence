class CurrentActiveScheduleEntity {
  final String scheduleId;
  final String subjectId;
  final String subjectName;
  final String subjectCode;
  final String classId;
  final String className;
  final String classCode;
  final String teacherId;
  final String teacherName;
  final String dayOfWeek;
  final String startTime;
  final String endTime;
  final String room;
  final String type;
  final bool isCurrentlyActive;
  final String status; // 'upcoming', 'ongoing', 'completed'
  final DateTime? nextStartTime;
  final DateTime? nextEndTime;
  final String? nextSubjectName;
  final String? nextClassName;
  final String? nextRoom;

  const CurrentActiveScheduleEntity({
    required this.scheduleId,
    required this.subjectId,
    required this.subjectName,
    required this.subjectCode,
    required this.classId,
    required this.className,
    required this.classCode,
    required this.teacherId,
    required this.teacherName,
    required this.dayOfWeek,
    required this.startTime,
    required this.endTime,
    required this.room,
    required this.type,
    required this.isCurrentlyActive,
    required this.status,
    this.nextStartTime,
    this.nextEndTime,
    this.nextSubjectName,
    this.nextClassName,
    this.nextRoom,
  });

  String get displayText {
    if (isCurrentlyActive) {
      return '$subjectName - $className';
    } else if (nextSubjectName != null && nextClassName != null) {
      return 'Selanjutnya: $nextSubjectName - $nextClassName';
    }
    return 'Tidak ada jadwal aktif';
  }

  String get timeRange {
    return '$startTime - $endTime';
  }

  String get fullDisplayText {
    if (isCurrentlyActive) {
      return '$subjectName - $className ($timeRange)';
    } else if (nextSubjectName != null && nextClassName != null) {
      return 'Selanjutnya: $nextSubjectName - $nextClassName ($timeRange)';
    }
    return 'Tidak ada jadwal aktif';
  }

  bool get hasNextSchedule {
    return nextSubjectName != null && nextClassName != null;
  }

  Map<String, dynamic> toJson() {
    return {
      'schedule_id': scheduleId,
      'subject_id': subjectId,
      'subject_name': subjectName,
      'subject_code': subjectCode,
      'class_id': classId,
      'class_name': className,
      'class_code': classCode,
      'teacher_id': teacherId,
      'teacher_name': teacherName,
      'day_of_week': dayOfWeek,
      'start_time': startTime,
      'end_time': endTime,
      'room': room,
      'type': type,
      'is_currently_active': isCurrentlyActive,
      'status': status,
      'next_start_time': nextStartTime?.toIso8601String(),
      'next_end_time': nextEndTime?.toIso8601String(),
      'next_subject_name': nextSubjectName,
      'next_class_name': nextClassName,
      'next_room': nextRoom,
    };
  }
}
