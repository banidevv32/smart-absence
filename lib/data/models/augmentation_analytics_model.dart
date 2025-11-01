import '../../domain/entities/augmentation_analytics_entity.dart';

class AugmentationAnalyticsModel extends AugmentationAnalyticsEntity {
  const AugmentationAnalyticsModel({
    required super.id,
    required super.userId,
    required super.classId,
    required super.date,
    required super.totalSessions,
    required super.completedSessions,
    required super.failedSessions,
    required super.totalOriginalPhotos,
    required super.totalAugmentedPhotos,
    required super.averageAccuracy,
    required super.averageProcessingTime,
    required super.techniqueUsage,
    required super.techniqueAccuracy,
    required super.totalFileSize,
    required super.mostUsedTechnique,
    required super.successRate,
    required super.createdAt,
    required super.updatedAt,
  });

  factory AugmentationAnalyticsModel.fromJson(Map<String, dynamic> json) {
    return AugmentationAnalyticsModel(
      id: json['id'] as String,
      userId: json['user_id'] as String,
      classId: json['class_id'] as String,
      date: DateTime.parse(json['date'] as String),
      totalSessions: json['total_sessions'] as int,
      completedSessions: json['completed_sessions'] as int,
      failedSessions: json['failed_sessions'] as int,
      totalOriginalPhotos: json['total_original_photos'] as int,
      totalAugmentedPhotos: json['total_augmented_photos'] as int,
      averageAccuracy: (json['average_accuracy'] as num).toDouble(),
      averageProcessingTime:
          (json['average_processing_time'] as num).toDouble(),
      techniqueUsage: Map<String, int>.from(json['technique_usage'] as Map),
      techniqueAccuracy: Map<String, double>.from(
        (json['technique_accuracy'] as Map).map(
          (key, value) => MapEntry(key as String, (value as num).toDouble()),
        ),
      ),
      totalFileSize: json['total_file_size'] as int,
      mostUsedTechnique: json['most_used_technique'] as String,
      successRate: (json['success_rate'] as num).toDouble(),
      createdAt: DateTime.parse(json['created_at'] as String),
      updatedAt: DateTime.parse(json['updated_at'] as String),
    );
  }

  factory AugmentationAnalyticsModel.fromEntity(
      AugmentationAnalyticsEntity entity) {
    return AugmentationAnalyticsModel(
      id: entity.id,
      userId: entity.userId,
      classId: entity.classId,
      date: entity.date,
      totalSessions: entity.totalSessions,
      completedSessions: entity.completedSessions,
      failedSessions: entity.failedSessions,
      totalOriginalPhotos: entity.totalOriginalPhotos,
      totalAugmentedPhotos: entity.totalAugmentedPhotos,
      averageAccuracy: entity.averageAccuracy,
      averageProcessingTime: entity.averageProcessingTime,
      techniqueUsage: entity.techniqueUsage,
      techniqueAccuracy: entity.techniqueAccuracy,
      totalFileSize: entity.totalFileSize,
      mostUsedTechnique: entity.mostUsedTechnique,
      successRate: entity.successRate,
      createdAt: entity.createdAt,
      updatedAt: entity.updatedAt,
    );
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

  AugmentationAnalyticsEntity toEntity() {
    return AugmentationAnalyticsEntity(
      id: id,
      userId: userId,
      classId: classId,
      date: date,
      totalSessions: totalSessions,
      completedSessions: completedSessions,
      failedSessions: failedSessions,
      totalOriginalPhotos: totalOriginalPhotos,
      totalAugmentedPhotos: totalAugmentedPhotos,
      averageAccuracy: averageAccuracy,
      averageProcessingTime: averageProcessingTime,
      techniqueUsage: techniqueUsage,
      techniqueAccuracy: techniqueAccuracy,
      totalFileSize: totalFileSize,
      mostUsedTechnique: mostUsedTechnique,
      successRate: successRate,
      createdAt: createdAt,
      updatedAt: updatedAt,
    );
  }
}
