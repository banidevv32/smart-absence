import '../../domain/entities/schedule_utilization_entity.dart';

class ScheduleUtilizationModel {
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

  ScheduleUtilizationModel({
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

  factory ScheduleUtilizationModel.fromJson(Map<String, dynamic> json) {
    return ScheduleUtilizationModel(
      id: json['id'],
      roomId: json['room_id'],
      roomName: json['room_name'],
      dayOfWeek: json['day_of_week'],
      timeSlot: json['time_slot'],
      utilizationCount: json['utilization_count'] ?? 0,
      utilizationPercentage: (json['utilization_percentage'] ?? 0.0).toDouble(),
      totalCapacity: json['total_capacity'] ?? 0,
      usedCapacity: json['used_capacity'] ?? 0,
      mostUsedSubject: json['most_used_subject'] ?? '',
      mostUsedTeacher: json['most_used_teacher'] ?? '',
      date: DateTime.parse(json['date']),
      createdAt: DateTime.parse(json['created_at']),
      updatedAt: DateTime.parse(json['updated_at']),
    );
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

  ScheduleUtilizationEntity toDomain() {
    return ScheduleUtilizationEntity(
      id: id,
      roomId: roomId,
      roomName: roomName,
      dayOfWeek: dayOfWeek,
      timeSlot: timeSlot,
      utilizationCount: utilizationCount,
      utilizationPercentage: utilizationPercentage,
      totalCapacity: totalCapacity,
      usedCapacity: usedCapacity,
      mostUsedSubject: mostUsedSubject,
      mostUsedTeacher: mostUsedTeacher,
      date: date,
      createdAt: createdAt,
      updatedAt: updatedAt,
    );
  }

  factory ScheduleUtilizationModel.fromDomain(
      ScheduleUtilizationEntity entity) {
    return ScheduleUtilizationModel(
      id: entity.id,
      roomId: entity.roomId,
      roomName: entity.roomName,
      dayOfWeek: entity.dayOfWeek,
      timeSlot: entity.timeSlot,
      utilizationCount: entity.utilizationCount,
      utilizationPercentage: entity.utilizationPercentage,
      totalCapacity: entity.totalCapacity,
      usedCapacity: entity.usedCapacity,
      mostUsedSubject: entity.mostUsedSubject,
      mostUsedTeacher: entity.mostUsedTeacher,
      date: entity.date,
      createdAt: entity.createdAt,
      updatedAt: entity.updatedAt,
    );
  }
}
