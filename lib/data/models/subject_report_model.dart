import '../../domain/entities/subject_report_entity.dart';

class SubjectReportModel {
  final String id;
  final String title;
  final String description;
  final String reportType;
  final String generatedBy;
  final Map<String, dynamic> filters;
  final Map<String, dynamic> data;
  final String? filePath;
  final bool isPublic;
  final DateTime? expiresAt;
  final DateTime createdAt;
  final DateTime updatedAt;

  const SubjectReportModel({
    required this.id,
    required this.title,
    required this.description,
    required this.reportType,
    required this.generatedBy,
    required this.filters,
    required this.data,
    this.filePath,
    required this.isPublic,
    this.expiresAt,
    required this.createdAt,
    required this.updatedAt,
  });

  factory SubjectReportModel.fromJson(Map<String, dynamic> json) {
    return SubjectReportModel(
      id: json['id'] as String,
      title: json['title'] as String,
      description: json['description'] as String,
      reportType: json['report_type'] as String,
      generatedBy: json['generated_by'] as String,
      filters: Map<String, dynamic>.from(json['filters'] as Map),
      data: Map<String, dynamic>.from(json['data'] as Map),
      filePath: json['file_path'] as String?,
      isPublic: json['is_public'] as bool,
      expiresAt: json['expires_at'] != null
          ? DateTime.parse(json['expires_at'] as String)
          : null,
      createdAt: DateTime.parse(json['created_at'] as String),
      updatedAt: DateTime.parse(json['updated_at'] as String),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'report_type': reportType,
      'generated_by': generatedBy,
      'filters': filters,
      'data': data,
      'file_path': filePath,
      'is_public': isPublic,
      'expires_at': expiresAt?.toIso8601String(),
      'created_at': createdAt.toIso8601String(),
      'updated_at': updatedAt.toIso8601String(),
    };
  }

  SubjectReportEntity toDomain() {
    return SubjectReportEntity(
      id: id,
      title: title,
      description: description,
      reportType: reportType,
      generatedBy: generatedBy,
      filters: filters,
      data: data,
      filePath: filePath,
      isPublic: isPublic,
      expiresAt: expiresAt,
      createdAt: createdAt,
      updatedAt: updatedAt,
    );
  }

  factory SubjectReportModel.fromDomain(SubjectReportEntity entity) {
    return SubjectReportModel(
      id: entity.id,
      title: entity.title,
      description: entity.description,
      reportType: entity.reportType,
      generatedBy: entity.generatedBy,
      filters: entity.filters,
      data: entity.data,
      filePath: entity.filePath,
      isPublic: entity.isPublic,
      expiresAt: entity.expiresAt,
      createdAt: entity.createdAt,
      updatedAt: entity.updatedAt,
    );
  }
}
