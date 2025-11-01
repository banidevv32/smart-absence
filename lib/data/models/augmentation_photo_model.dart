import '../../domain/entities/augmentation_photo_entity.dart';

class AugmentationPhotoModel extends AugmentationPhotoEntity {
  const AugmentationPhotoModel({
    required super.id,
    required super.sessionId,
    required super.originalPhotoUrl,
    required super.augmentedPhotoUrl,
    required super.technique,
    required super.description,
    required super.parameters,
    required super.status,
    super.errorMessage,
    required super.fileSize,
    required super.fileFormat,
    required super.resolution,
    required super.quality,
    required super.createdAt,
    required super.updatedAt,
  });

  factory AugmentationPhotoModel.fromJson(Map<String, dynamic> json) {
    return AugmentationPhotoModel(
      id: json['id'] as String,
      sessionId: json['session_id'] as String,
      originalPhotoUrl: json['original_photo_url'] as String,
      augmentedPhotoUrl: json['augmented_photo_url'] as String,
      technique: json['technique'] as String,
      description: json['description'] as String,
      parameters: Map<String, dynamic>.from(json['parameters'] as Map),
      status: json['status'] as String,
      errorMessage: json['error_message'] as String?,
      fileSize: json['file_size'] as int,
      fileFormat: json['file_format'] as String,
      resolution: json['resolution'] as String,
      quality: (json['quality'] as num).toDouble(),
      createdAt: DateTime.parse(json['created_at'] as String),
      updatedAt: DateTime.parse(json['updated_at'] as String),
    );
  }

  factory AugmentationPhotoModel.fromEntity(AugmentationPhotoEntity entity) {
    return AugmentationPhotoModel(
      id: entity.id,
      sessionId: entity.sessionId,
      originalPhotoUrl: entity.originalPhotoUrl,
      augmentedPhotoUrl: entity.augmentedPhotoUrl,
      technique: entity.technique,
      description: entity.description,
      parameters: entity.parameters,
      status: entity.status,
      errorMessage: entity.errorMessage,
      fileSize: entity.fileSize,
      fileFormat: entity.fileFormat,
      resolution: entity.resolution,
      quality: entity.quality,
      createdAt: entity.createdAt,
      updatedAt: entity.updatedAt,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'session_id': sessionId,
      'original_photo_url': originalPhotoUrl,
      'augmented_photo_url': augmentedPhotoUrl,
      'technique': technique,
      'description': description,
      'parameters': parameters,
      'status': status,
      'error_message': errorMessage,
      'file_size': fileSize,
      'file_format': fileFormat,
      'resolution': resolution,
      'quality': quality,
      'created_at': createdAt.toIso8601String(),
      'updated_at': updatedAt.toIso8601String(),
    };
  }

  AugmentationPhotoEntity toEntity() {
    return AugmentationPhotoEntity(
      id: id,
      sessionId: sessionId,
      originalPhotoUrl: originalPhotoUrl,
      augmentedPhotoUrl: augmentedPhotoUrl,
      technique: technique,
      description: description,
      parameters: parameters,
      status: status,
      errorMessage: errorMessage,
      fileSize: fileSize,
      fileFormat: fileFormat,
      resolution: resolution,
      quality: quality,
      createdAt: createdAt,
      updatedAt: updatedAt,
    );
  }
}
