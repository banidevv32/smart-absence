class SubjectUtilizationEntity {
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

  const SubjectUtilizationEntity({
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
}
