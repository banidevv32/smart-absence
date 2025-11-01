class AugmentationTechniqueEntity {
  final String id;
  final String name;
  final String displayName;
  final String description;
  final String category; // 'geometric', 'color', 'noise', 'blur', 'crop'
  final bool isActive;
  final Map<String, dynamic> defaultParameters;
  final List<String> supportedFormats; // e.g., ['JPEG', 'PNG', 'WEBP']
  final int minResolution; // Minimum resolution in pixels
  final int maxResolution; // Maximum resolution in pixels
  final double processingTime; // Average processing time in seconds
  final DateTime createdAt;
  final DateTime updatedAt;

  const AugmentationTechniqueEntity({
    required this.id,
    required this.name,
    required this.displayName,
    required this.description,
    required this.category,
    required this.isActive,
    required this.defaultParameters,
    required this.supportedFormats,
    required this.minResolution,
    required this.maxResolution,
    required this.processingTime,
    required this.createdAt,
    required this.updatedAt,
  });

  bool supportsFormat(String format) {
    return supportedFormats.contains(format.toUpperCase());
  }

  bool supportsResolution(int resolution) {
    return resolution >= minResolution && resolution <= maxResolution;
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
}
