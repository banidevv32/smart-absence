class SubjectEntity {
  final String id;
  final String name;
  final String code;
  final String description;
  final String teacherId;
  final String classId;
  final int credits;
  final String semester;
  final String academicYear;
  final bool isActive;
  final DateTime createdAt;
  final DateTime updatedAt;

  const SubjectEntity({
    required this.id,
    required this.name,
    required this.code,
    required this.description,
    required this.teacherId,
    required this.classId,
    required this.credits,
    required this.semester,
    required this.academicYear,
    required this.isActive,
    required this.createdAt,
    required this.updatedAt,
  });
}
