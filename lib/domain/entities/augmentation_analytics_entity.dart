class AugmentationAnalyticsEntity {
  final String id;
  final String userId;
  final String classId;
  final DateTime date;
  final int totalSessions;
  final int completedSessions;
  final int failedSessions;
  final int totalOriginalPhotos;
  final int totalAugmentedPhotos;
  final double averageAccuracy;
  final double averageProcessingTime; // in seconds
  final Map<String, int> techniqueUsage; // technique -> count
  final Map<String, double> techniqueAccuracy; // technique -> accuracy
  final int totalFileSize; // in bytes
  final String mostUsedTechnique;
  final double successRate;
  final DateTime createdAt;
  final DateTime updatedAt;

  const AugmentationAnalyticsEntity({
    required this.id,
    required this.userId,
    required this.classId,
    required this.date,
    required this.totalSessions,
    required this.completedSessions,
    required this.failedSessions,
    required this.totalOriginalPhotos,
    required this.totalAugmentedPhotos,
    required this.averageAccuracy,
    required this.averageProcessingTime,
    required this.techniqueUsage,
    required this.techniqueAccuracy,
    required this.totalFileSize,
    required this.mostUsedTechnique,
    required this.successRate,
    required this.createdAt,
    required this.updatedAt,
  });

  double get completionRate {
    if (totalSessions == 0) return 0.0;
    return (completedSessions / totalSessions) * 100;
  }

  double get failureRate {
    if (totalSessions == 0) return 0.0;
    return (failedSessions / totalSessions) * 100;
  }

  double get augmentationRatio {
    if (totalOriginalPhotos == 0) return 0.0;
    return totalAugmentedPhotos / totalOriginalPhotos;
  }

  String get totalFileSizeFormatted {
    if (totalFileSize < 1024) return '${totalFileSize}B';
    if (totalFileSize < 1024 * 1024)
      return '${(totalFileSize / 1024).toStringAsFixed(1)}KB';
    if (totalFileSize < 1024 * 1024 * 1024)
      return '${(totalFileSize / (1024 * 1024)).toStringAsFixed(1)}MB';
    return '${(totalFileSize / (1024 * 1024 * 1024)).toStringAsFixed(1)}GB';
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'user_id': userId,
      'class_id': classId,
      'date': date.toIso8601String().split('T')[0], // Date only
      'total_sessions': totalSessions,
      'completed_sessions': completedSessions,
      'failed_sessions': failedSessions,
      'total_original_photos': totalOriginalPhotos,
      'total_augmented_photos': totalAugmentedPhotos,
      'average_accuracy': averageAccuracy,
      'average_processing_time': averageProcessingTime,
      'technique_usage': techniqueUsage,
      'technique_accuracy': techniqueAccuracy,
      'total_file_size': totalFileSize,
      'most_used_technique': mostUsedTechnique,
      'success_rate': successRate,
      'created_at': createdAt.toIso8601String(),
      'updated_at': updatedAt.toIso8601String(),
    };
  }
}
