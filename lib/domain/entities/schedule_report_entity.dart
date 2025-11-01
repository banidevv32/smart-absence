class ScheduleReportEntity {
  final String id;
  final String title;
  final String description;
  final String reportType; // 'daily', 'weekly', 'monthly', 'semester', 'custom'
  final String generatedBy;
  final Map<String, dynamic> filters;
  final Map<String, dynamic> data;
  final String? filePath;
  final bool isPublic;
  final DateTime? expiresAt;
  final DateTime createdAt;
  final DateTime updatedAt;

  const ScheduleReportEntity({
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

  bool get isExpired {
    if (expiresAt == null) return false;
    return DateTime.now().isAfter(expiresAt!);
  }

  bool get hasFile {
    return filePath != null && filePath!.isNotEmpty;
  }

  Map<String, dynamic> get summaryData {
    return {
      'totalSessions': data['totalSessions'] ?? 0,
      'completedSessions': data['completedSessions'] ?? 0,
      'cancelledSessions': data['cancelledSessions'] ?? 0,
      'averageAttendance': data['averageAttendance'] ?? 0.0,
      'mostActiveDay': data['mostActiveDay'] ?? '',
      'mostActiveTime': data['mostActiveTime'] ?? '',
    };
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
}
