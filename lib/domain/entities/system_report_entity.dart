class SystemReportEntity {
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

  const SystemReportEntity({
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

  SystemReportEntity copyWith({
    String? id,
    String? title,
    String? description,
    String? reportType,
    String? generatedBy,
    Map<String, dynamic>? filters,
    Map<String, dynamic>? data,
    String? filePath,
    bool? isPublic,
    DateTime? expiresAt,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return SystemReportEntity(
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
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is SystemReportEntity &&
        other.id == id &&
        other.title == title &&
        other.description == description &&
        other.reportType == reportType &&
        other.generatedBy == generatedBy &&
        other.filters == filters &&
        other.data == data &&
        other.filePath == filePath &&
        other.isPublic == isPublic &&
        other.expiresAt == expiresAt &&
        other.createdAt == createdAt &&
        other.updatedAt == updatedAt;
  }

  @override
  int get hashCode {
    return id.hashCode ^
        title.hashCode ^
        description.hashCode ^
        reportType.hashCode ^
        generatedBy.hashCode ^
        filters.hashCode ^
        data.hashCode ^
        filePath.hashCode ^
        isPublic.hashCode ^
        expiresAt.hashCode ^
        createdAt.hashCode ^
        updatedAt.hashCode;
  }

  @override
  String toString() {
    return 'SystemReportEntity(id: $id, title: $title, description: $description, reportType: $reportType, generatedBy: $generatedBy, filters: $filters, data: $data, filePath: $filePath, isPublic: $isPublic, expiresAt: $expiresAt, createdAt: $createdAt, updatedAt: $updatedAt)';
  }
}
