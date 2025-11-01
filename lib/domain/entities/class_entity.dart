class ClassEntity {
  final String id;
  final String name;
  final String code;
  final String description;
  final String academicYear;
  final String semester;
  final int maxStudents;
  final bool isActive;
  final DateTime createdAt;
  final DateTime updatedAt;

  const ClassEntity({
    required this.id,
    required this.name,
    required this.code,
    required this.description,
    required this.academicYear,
    required this.semester,
    required this.maxStudents,
    required this.isActive,
    required this.createdAt,
    required this.updatedAt,
  });
}
