class AugmentationPhotoEntity {
  final String id;
  final String sessionId;
  final String originalPhotoUrl;
  final String augmentedPhotoUrl;
  final String
      technique; // e.g., 'rotation', 'flip', 'brightness', 'contrast', 'zoom'
  final String description; // e.g., 'Rotasi 15°', 'Flip Horizontal'
  final Map<String, dynamic> parameters; // Technique-specific parameters
  final String status; // 'processing', 'completed', 'failed'
  final String? errorMessage;
  final int fileSize; // Size in bytes
  final String fileFormat; // e.g., 'JPEG', 'PNG'
  final String resolution; // e.g., '224x224'
  final double quality; // Quality score 0-100
  final DateTime createdAt;
  final DateTime updatedAt;

  const AugmentationPhotoEntity({
    required this.id,
    required this.sessionId,
    required this.originalPhotoUrl,
    required this.augmentedPhotoUrl,
    required this.technique,
    required this.description,
    required this.parameters,
    required this.status,
    this.errorMessage,
    required this.fileSize,
    required this.fileFormat,
    required this.resolution,
    required this.quality,
    required this.createdAt,
    required this.updatedAt,
  });

  bool get isCompleted => status == 'completed';
  bool get isProcessing => status == 'processing';
  bool get isFailed => status == 'failed';

  String get fileSizeFormatted {
    if (fileSize < 1024) return '${fileSize}B';
    if (fileSize < 1024 * 1024)
      return '${(fileSize / 1024).toStringAsFixed(1)}KB';
    return '${(fileSize / (1024 * 1024)).toStringAsFixed(1)}MB';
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
}
