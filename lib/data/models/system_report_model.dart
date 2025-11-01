import '../../domain/entities/system_report_entity.dart';

class SystemReportModel extends SystemReportEntity {
  const SystemReportModel({
    required super.id,
    required super.title,
    required super.description,
    required super.reportType,
    required super.generatedBy,
    required super.filters,
    required super.data,
    super.filePath,
    required super.isPublic,
    super.expiresAt,
    required super.createdAt,
    required super.updatedAt,
  });

  factory SystemReportModel.fromJson(Map<String, dynamic> json) {
    return SystemReportModel(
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

  factory SystemReportModel.fromEntity(SystemReportEntity entity) {
    return SystemReportModel(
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

  SystemReportEntity toEntity() {
    return SystemReportEntity(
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
}
