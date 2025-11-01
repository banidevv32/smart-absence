import '../../domain/entities/schedule_report_entity.dart';

class ScheduleReportModel {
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

  ScheduleReportModel({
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

  factory ScheduleReportModel.fromJson(Map<String, dynamic> json) {
    return ScheduleReportModel(
      id: json['id'],
      title: json['title'],
      description: json['description'] ?? '',
      reportType: json['report_type'],
      generatedBy: json['generated_by'],
      filters: Map<String, dynamic>.from(json['filters'] ?? {}),
      data: Map<String, dynamic>.from(json['data'] ?? {}),
      filePath: json['file_path'],
      isPublic: json['is_public'] ?? false,
      expiresAt: json['expires_at'] != null
          ? DateTime.parse(json['expires_at'])
          : null,
      createdAt: DateTime.parse(json['created_at']),
      updatedAt: DateTime.parse(json['updated_at']),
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

  ScheduleReportEntity toDomain() {
    return ScheduleReportEntity(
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

  factory ScheduleReportModel.fromDomain(ScheduleReportEntity entity) {
    return ScheduleReportModel(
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
