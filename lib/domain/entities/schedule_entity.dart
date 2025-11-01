class ScheduleEntity {
  final String id;
  final String subjectId;
  final String teacherId;
  final String classId;
  final String dayOfWeek; // 'monday', 'tuesday', etc.
  final String startTime; // Format: 'HH:mm'
  final String endTime; // Format: 'HH:mm'
  final String room;
  final String type; // 'lecture', 'lab', 'tutorial', 'exam'
  final bool isActive;
  final DateTime createdAt;
  final DateTime updatedAt;

  const ScheduleEntity({
    required this.id,
    required this.subjectId,
    required this.teacherId,
    required this.classId,
    required this.dayOfWeek,
    required this.startTime,
    required this.endTime,
    required this.room,
    required this.type,
    required this.isActive,
    required this.createdAt,
    required this.updatedAt,
  });

  bool get isToday {
    final now = DateTime.now();
    final today = now.weekday;
    final dayMap = {
      1: 'monday',
      2: 'tuesday',
      3: 'wednesday',
      4: 'thursday',
      5: 'friday',
      6: 'saturday',
      7: 'sunday',
    };
    return dayOfWeek == dayMap[today];
  }

  bool get isCurrentTime {
    if (!isToday) return false;

    final now = DateTime.now();
    final currentTime =
        '${now.hour.toString().padLeft(2, '0')}:${now.minute.toString().padLeft(2, '0')}';

    return currentTime.compareTo(startTime) >= 0 &&
        currentTime.compareTo(endTime) <= 0;
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'subject_id': subjectId,
      'teacher_id': teacherId,
      'class_id': classId,
      'day_of_week': dayOfWeek,
      'start_time': startTime,
      'end_time': endTime,
      'room': room,
      'type': type,
      'is_active': isActive,
      'created_at': createdAt.toIso8601String(),
      'updated_at': updatedAt.toIso8601String(),
    };
  }
}
