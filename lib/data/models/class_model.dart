import '../../domain/entities/class_entity.dart';

class ClassModel {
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

  const ClassModel({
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

  factory ClassModel.fromJson(Map<String, dynamic> json) {
    return ClassModel(
      id: json['id'] as String,
      name: json['name'] as String,
      code: json['code'] as String,
      description: json['description'] as String,
      academicYear: json['academic_year'] as String,
      semester: json['semester'] as String,
      maxStudents: json['max_students'] as int,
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
      'academic_year': academicYear,
      'semester': semester,
      'max_students': maxStudents,
      'is_active': isActive,
      'created_at': createdAt.toIso8601String(),
      'updated_at': updatedAt.toIso8601String(),
    };
  }

  ClassEntity toDomain() {
    return ClassEntity(
      id: id,
      name: name,
      code: code,
      description: description,
      academicYear: academicYear,
      semester: semester,
      maxStudents: maxStudents,
      isActive: isActive,
      createdAt: createdAt,
      updatedAt: updatedAt,
    );
  }

  factory ClassModel.fromDomain(ClassEntity entity) {
    return ClassModel(
      id: entity.id,
      name: entity.name,
      code: entity.code,
      description: entity.description,
      academicYear: entity.academicYear,
      semester: entity.semester,
      maxStudents: entity.maxStudents,
      isActive: entity.isActive,
      createdAt: entity.createdAt,
      updatedAt: entity.updatedAt,
    );
  }
}
