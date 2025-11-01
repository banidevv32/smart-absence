class TeacherClassEntity {
  final String id;
  final String teacherId;
  final String classId;
  final String className;
  final String classCode;
  final String academicYear;
  final String semester;
  final int studentCount;
  final bool isActive;
  final DateTime assignedAt;
  final DateTime createdAt;
  final DateTime updatedAt;

  const TeacherClassEntity({
    required this.id,
    required this.teacherId,
    required this.classId,
    required this.className,
    required this.classCode,
    required this.academicYear,
    required this.semester,
    required this.studentCount,
    required this.isActive,
    required this.assignedAt,
    required this.createdAt,
    required this.updatedAt,
  });
}
