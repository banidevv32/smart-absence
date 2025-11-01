enum AttendanceReportType {
  daily,
  weekly,
  monthly,
  semester,
  custom;

  String get displayName {
    switch (this) {
      case AttendanceReportType.daily:
        return 'Daily';
      case AttendanceReportType.weekly:
        return 'Weekly';
      case AttendanceReportType.monthly:
        return 'Monthly';
      case AttendanceReportType.semester:
        return 'Semester';
      case AttendanceReportType.custom:
        return 'Custom';
    }
  }
}

class AttendanceReportEntity {
  final String id;
  final String title;
  final String? description;
  final AttendanceReportType reportType;
  final String generatedBy;
  final Map<String, dynamic> filters;
  final Map<String, dynamic> data;
  final String? filePath;
  final bool isPublic;
  final DateTime? expiresAt;
  final DateTime createdAt;
  final DateTime updatedAt;

  const AttendanceReportEntity({
    required this.id,
    required this.title,
    this.description,
    required this.reportType,
    required this.generatedBy,
    required this.filters,
    required this.data,
    this.filePath,
    this.isPublic = false,
    this.expiresAt,
    required this.createdAt,
    required this.updatedAt,
  });

  bool get isExpired => expiresAt != null && DateTime.now().isAfter(expiresAt!);
  bool get hasFile => filePath != null && filePath!.isNotEmpty;

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'report_type': reportType.name,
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

  factory AttendanceReportEntity.fromJson(Map<String, dynamic> json) {
    return AttendanceReportEntity(
      id: json['id'] as String,
      title: json['title'] as String,
      description: json['description'] as String?,
      reportType: AttendanceReportType.values.firstWhere(
        (e) => e.name == json['report_type'],
        orElse: () => AttendanceReportType.custom,
      ),
      generatedBy: json['generated_by'] as String,
      filters: Map<String, dynamic>.from(json['filters'] as Map),
      data: Map<String, dynamic>.from(json['data'] as Map),
      filePath: json['file_path'] as String?,
      isPublic: json['is_public'] as bool? ?? false,
      expiresAt: json['expires_at'] != null
          ? DateTime.parse(json['expires_at'] as String)
          : null,
      createdAt: DateTime.parse(json['created_at'] as String),
      updatedAt: DateTime.parse(json['updated_at'] as String),
    );
  }

  AttendanceReportEntity copyWith({
    String? id,
    String? title,
    String? description,
    AttendanceReportType? reportType,
    String? generatedBy,
    Map<String, dynamic>? filters,
    Map<String, dynamic>? data,
    String? filePath,
    bool? isPublic,
    DateTime? expiresAt,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return AttendanceReportEntity(
      id: id ?? this.id,
      title: title ?? this.title,
      description: description ?? this.description,
      reportType: reportType ?? this.reportType,
      generatedBy: generatedBy ?? this.generatedBy,
      filters: filters ?? this.filters,
      data: data ?? this.data,
      filePath: filePath ?? this.filePath,
      isPublic: isPublic ?? this.isPublic,
      expiresAt: expiresAt ?? this.expiresAt,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  @override
  String toString() {
    return 'AttendanceReportEntity(id: $id, title: $title, reportType: $reportType, generatedBy: $generatedBy, createdAt: $createdAt)';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is AttendanceReportEntity && other.id == id;
  }

  @override
  int get hashCode => id.hashCode;
}
