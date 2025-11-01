import '../../domain/entities/augmentation_technique_entity.dart';

class AugmentationTechniqueModel extends AugmentationTechniqueEntity {
  const AugmentationTechniqueModel({
    required super.id,
    required super.name,
    required super.displayName,
    required super.description,
    required super.category,
    required super.isActive,
    required super.defaultParameters,
    required super.supportedFormats,
    required super.minResolution,
    required super.maxResolution,
    required super.processingTime,
    required super.createdAt,
    required super.updatedAt,
  });

  factory AugmentationTechniqueModel.fromJson(Map<String, dynamic> json) {
    return AugmentationTechniqueModel(
      id: json['id'] as String,
      name: json['name'] as String,
      displayName: json['display_name'] as String,
      description: json['description'] as String,
      category: json['category'] as String,
      isActive: json['is_active'] as bool,
      defaultParameters:
          Map<String, dynamic>.from(json['default_parameters'] as Map),
      supportedFormats: List<String>.from(json['supported_formats'] as List),
      minResolution: json['min_resolution'] as int,
      maxResolution: json['max_resolution'] as int,
      processingTime: (json['processing_time'] as num).toDouble(),
      createdAt: DateTime.parse(json['created_at'] as String),
      updatedAt: DateTime.parse(json['updated_at'] as String),
    );
  }

  factory AugmentationTechniqueModel.fromEntity(
      AugmentationTechniqueEntity entity) {
    return AugmentationTechniqueModel(
      id: entity.id,
      name: entity.name,
      displayName: entity.displayName,
      description: entity.description,
      category: entity.category,
      isActive: entity.isActive,
      defaultParameters: entity.defaultParameters,
      supportedFormats: entity.supportedFormats,
      minResolution: entity.minResolution,
      maxResolution: entity.maxResolution,
      processingTime: entity.processingTime,
      createdAt: entity.createdAt,
      updatedAt: entity.updatedAt,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'display_name': displayName,
      'description': description,
      'category': category,
      'is_active': isActive,
      'default_parameters': defaultParameters,
      'supported_formats': supportedFormats,
      'min_resolution': minResolution,
      'max_resolution': maxResolution,
      'processing_time': processingTime,
      'created_at': createdAt.toIso8601String(),
      'updated_at': updatedAt.toIso8601String(),
    };
  }

  AugmentationTechniqueEntity toEntity() {
    return AugmentationTechniqueEntity(
      id: id,
      name: name,
      displayName: displayName,
      description: description,
      category: category,
      isActive: isActive,
      defaultParameters: defaultParameters,
      supportedFormats: supportedFormats,
      minResolution: minResolution,
      maxResolution: maxResolution,
      processingTime: processingTime,
      createdAt: createdAt,
      updatedAt: updatedAt,
    );
  }
}
