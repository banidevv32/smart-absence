import '../../domain/entities/subject_entity.dart';

class SubjectModel {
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

  const SubjectModel({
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

  factory SubjectModel.fromJson(Map<String, dynamic> json) {
    return SubjectModel(
      id: json['id'] as String,
      name: json['name'] as String,
      code: json['code'] as String,
      description: json['description'] as String,
      teacherId: json['teacher_id'] as String,
      classId: json['class_id'] as String,
      credits: json['credits'] as int,
      semester: json['semester'] as String,
      academicYear: json['academic_year'] as String,
      isActive: json['is_active'] as bool,
      createdAt: DateTime.parse(json['created_at'] as String),
      updatedAt: DateTime.parse(json['updated_at'] as String),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'code': code,
      'description': description,
      'teacher_id': teacherId,
      'class_id': classId,
      'credits': credits,
      'semester': semester,
      'academic_year': academicYear,
      'is_active': isActive,
      'created_at': createdAt.toIso8601String(),
      'updated_at': updatedAt.toIso8601String(),
    };
  }

  SubjectEntity toDomain() {
    return SubjectEntity(
      id: id,
      name: name,
      code: code,
      description: description,
      teacherId: teacherId,
      classId: classId,
      credits: credits,
      semester: semester,
      academicYear: academicYear,
      isActive: isActive,
      createdAt: createdAt,
      updatedAt: updatedAt,
    );
  }

  factory SubjectModel.fromDomain(SubjectEntity entity) {
    return SubjectModel(
      id: entity.id,
      name: entity.name,
      code: entity.code,
      description: entity.description,
      teacherId: entity.teacherId,
      classId: entity.classId,
      credits: entity.credits,
      semester: entity.semester,
      academicYear: entity.academicYear,
      isActive: entity.isActive,
      createdAt: entity.createdAt,
      updatedAt: entity.updatedAt,
    );
  }
}
