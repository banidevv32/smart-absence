import '../../domain/entities/subject_utilization_entity.dart';

class SubjectUtilizationModel {
  final String id;
  final String subjectId;
  final String subjectName;
  final String classId;
  final String className;
  final String dayOfWeek;
  final String timeSlot;
  final int utilizationCount;
  final double utilizationPercentage;
  final int totalCapacity;
  final int usedCapacity;
  final String mostUsedRoom;
  final String mostUsedTeacher;
  final DateTime date;
  final DateTime createdAt;
  final DateTime updatedAt;

  const SubjectUtilizationModel({
    required this.id,
    required this.subjectId,
    required this.subjectName,
    required this.classId,
    required this.className,
    required this.dayOfWeek,
    required this.timeSlot,
    required this.utilizationCount,
    required this.utilizationPercentage,
    required this.totalCapacity,
    required this.usedCapacity,
    required this.mostUsedRoom,
    required this.mostUsedTeacher,
    required this.date,
    required this.createdAt,
    required this.updatedAt,
  });

  factory SubjectUtilizationModel.fromJson(Map<String, dynamic> json) {
    return SubjectUtilizationModel(
      id: json['id'] as String,
      subjectId: json['subject_id'] as String,
      subjectName: json['subject_name'] as String,
      classId: json['class_id'] as String,
      className: json['class_name'] as String,
      dayOfWeek: json['day_of_week'] as String,
      timeSlot: json['time_slot'] as String,
      utilizationCount: json['utilization_count'] as int,
      utilizationPercentage: (json['utilization_percentage'] as num).toDouble(),
      totalCapacity: json['total_capacity'] as int,
      usedCapacity: json['used_capacity'] as int,
      mostUsedRoom: json['most_used_room'] as String,
      mostUsedTeacher: json['most_used_teacher'] as String,
      date: DateTime.parse(json['date'] as String),
      createdAt: DateTime.parse(json['created_at'] as String),
      updatedAt: DateTime.parse(json['updated_at'] as String),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'subject_id': subjectId,
      'subject_name': subjectName,
      'class_id': classId,
      'class_name': className,
      'day_of_week': dayOfWeek,
      'time_slot': timeSlot,
      'utilization_count': utilizationCount,
      'utilization_percentage': utilizationPercentage,
      'total_capacity': totalCapacity,
      'used_capacity': usedCapacity,
      'most_used_room': mostUsedRoom,
      'most_used_teacher': mostUsedTeacher,
      'date': date.toIso8601String().split('T')[0],
      'created_at': createdAt.toIso8601String(),
      'updated_at': updatedAt.toIso8601String(),
    };
  }

  SubjectUtilizationEntity toDomain() {
    return SubjectUtilizationEntity(
      id: id,
      subjectId: subjectId,
      subjectName: subjectName,
      classId: classId,
      className: className,
      dayOfWeek: dayOfWeek,
      timeSlot: timeSlot,
      utilizationCount: utilizationCount,
      utilizationPercentage: utilizationPercentage,
      totalCapacity: totalCapacity,
      usedCapacity: usedCapacity,
      mostUsedRoom: mostUsedRoom,
      mostUsedTeacher: mostUsedTeacher,
      date: date,
      createdAt: createdAt,
      updatedAt: updatedAt,
    );
  }

  factory SubjectUtilizationModel.fromDomain(SubjectUtilizationEntity entity) {
    return SubjectUtilizationModel(
      id: entity.id,
      subjectId: entity.subjectId,
      subjectName: entity.subjectName,
      classId: entity.classId,
      className: entity.className,
      dayOfWeek: entity.dayOfWeek,
      timeSlot: entity.timeSlot,
      utilizationCount: entity.utilizationCount,
      utilizationPercentage: entity.utilizationPercentage,
      totalCapacity: entity.totalCapacity,
      usedCapacity: entity.usedCapacity,
      mostUsedRoom: entity.mostUsedRoom,
      mostUsedTeacher: entity.mostUsedTeacher,
      date: entity.date,
      createdAt: entity.createdAt,
      updatedAt: entity.updatedAt,
    );
  }
}
