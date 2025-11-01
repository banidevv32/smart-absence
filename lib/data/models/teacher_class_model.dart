import '../../domain/entities/teacher_class_entity.dart';

class TeacherClassModel {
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

  const TeacherClassModel({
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

  factory TeacherClassModel.fromJson(Map<String, dynamic> json) {
    return TeacherClassModel(
      id: json['id'] as String,
      teacherId: json['teacher_id'] as String,
      classId: json['class_id'] as String,
      className: json['class_name'] as String,
      classCode: json['class_code'] as String,
      academicYear: json['academic_year'] as String,
      semester: json['semester'] as String,
      studentCount: json['student_count'] as int,
      isActive: json['is_active'] as bool,
      assignedAt: DateTime.parse(json['assigned_at'] as String),
      createdAt: DateTime.parse(json['created_at'] as String),
      updatedAt: DateTime.parse(json['updated_at'] as String),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'teacher_id': teacherId,
      'class_id': classId,
      'class_name': className,
      'class_code': classCode,
      'academic_year': academicYear,
      'semester': semester,
      'student_count': studentCount,
      'is_active': isActive,
      'assigned_at': assignedAt.toIso8601String(),
      'created_at': createdAt.toIso8601String(),
      'updated_at': updatedAt.toIso8601String(),
    };
  }

  TeacherClassEntity toDomain() {
    return TeacherClassEntity(
      id: id,
      teacherId: teacherId,
      classId: classId,
      className: className,
      classCode: classCode,
      academicYear: academicYear,
      semester: semester,
      studentCount: studentCount,
      isActive: isActive,
      assignedAt: assignedAt,
      createdAt: createdAt,
      updatedAt: updatedAt,
    );
  }

  factory TeacherClassModel.fromDomain(TeacherClassEntity entity) {
    return TeacherClassModel(
      id: entity.id,
      teacherId: entity.teacherId,
      classId: entity.classId,
      className: entity.className,
      classCode: entity.classCode,
      academicYear: entity.academicYear,
      semester: entity.semester,
      studentCount: entity.studentCount,
      isActive: entity.isActive,
      assignedAt: entity.assignedAt,
      createdAt: entity.createdAt,
      updatedAt: entity.updatedAt,
    );
  }
}
