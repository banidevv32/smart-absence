class SubjectReportEntity {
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

  const SubjectReportEntity({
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
}
