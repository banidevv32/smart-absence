class ScheduleUtilizationEntity {
  final String id;
  final String roomId;
  final String roomName;
  final String dayOfWeek;
  final String timeSlot;
  final int utilizationCount;
  final double utilizationPercentage;
  final int totalCapacity;
  final int usedCapacity;
  final String mostUsedSubject;
  final String mostUsedTeacher;
  final DateTime date;
  final DateTime createdAt;
  final DateTime updatedAt;

  const ScheduleUtilizationEntity({
    required this.id,
    required this.roomId,
    required this.roomName,
    required this.dayOfWeek,
    required this.timeSlot,
    required this.utilizationCount,
    required this.utilizationPercentage,
    required this.totalCapacity,
    required this.usedCapacity,
    required this.mostUsedSubject,
    required this.mostUsedTeacher,
    required this.date,
    required this.createdAt,
    required this.updatedAt,
  });

  bool get isFullyUtilized {
    return utilizationPercentage >= 100.0;
  }

  bool get isUnderutilized {
    return utilizationPercentage < 50.0;
  }

  bool get isOverutilized {
    return usedCapacity > totalCapacity;
  }

  int get availableCapacity {
    return totalCapacity - usedCapacity;
  }

  double get efficiency {
    if (totalCapacity == 0) return 0.0;
    return (usedCapacity / totalCapacity) * 100;
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'room_id': roomId,
      'room_name': roomName,
      'day_of_week': dayOfWeek,
      'time_slot': timeSlot,
      'utilization_count': utilizationCount,
      'utilization_percentage': utilizationPercentage,
      'total_capacity': totalCapacity,
      'used_capacity': usedCapacity,
      'most_used_subject': mostUsedSubject,
      'most_used_teacher': mostUsedTeacher,
      'date': date.toIso8601String().split('T')[0],
      'created_at': createdAt.toIso8601String(),
      'updated_at': updatedAt.toIso8601String(),
    };
  }
}
