class AugmentationSessionEntity {
  final String id;
  final String userId;
  final String studentId;
  final String studentName;
  final String className;
  final String status; // 'processing', 'completed', 'failed', 'cancelled'
  final int originalPhotoCount;
  final int augmentedPhotoCount;
  final double accuracy;
  final String duration; // e.g., "2m 15s"
  final DateTime startTime;
  final DateTime? endTime;
  final String? notes;
  final String? errorMessage;
  final List<String> techniques; // e.g., ['rotation', 'flip', 'brightness']
  final String resolution; // e.g., "224x224"
  final String outputFormat; // e.g., "JPEG"
  final String quality; // e.g., "Excellent"
  final String inputFolder;
  final String outputFolder;
  final List<String> fileFormats;
  final String totalSize;
  final String? initiatedBy; // Teacher or admin who initiated the process
  final DateTime createdAt;
  final DateTime updatedAt;

  const AugmentationSessionEntity({
    required this.id,
    required this.userId,
    required this.studentId,
    required this.studentName,
    required this.className,
    required this.status,
    required this.originalPhotoCount,
    required this.augmentedPhotoCount,
    required this.accuracy,
    required this.duration,
    required this.startTime,
    this.endTime,
    this.notes,
    this.errorMessage,
    required this.techniques,
    required this.resolution,
    required this.outputFormat,
    required this.quality,
    required this.inputFolder,
    required this.outputFolder,
    required this.fileFormats,
    required this.totalSize,
    this.initiatedBy,
    required this.createdAt,
    required this.updatedAt,
  });

  bool get isCompleted => status == 'completed';
  bool get isProcessing => status == 'processing';
  bool get isFailed => status == 'failed';
  bool get isCancelled => status == 'cancelled';

  Duration? get processingDuration {
    if (endTime != null) {
      return endTime!.difference(startTime);
    }
    return null;
  }

  double get successRate {
    if (originalPhotoCount == 0) return 0.0;
    return (augmentedPhotoCount / originalPhotoCount) * 100;
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'user_id': userId,
      'student_id': studentId,
      'student_name': studentName,
      'class_name': className,
      'status': status,
      'original_photo_count': originalPhotoCount,
      'augmented_photo_count': augmentedPhotoCount,
      'accuracy': accuracy,
      'duration': duration,
      'start_time': startTime.toIso8601String(),
      'end_time': endTime?.toIso8601String(),
      'notes': notes,
      'error_message': errorMessage,
      'techniques': techniques,
      'resolution': resolution,
      'output_format': outputFormat,
      'quality': quality,
      'input_folder': inputFolder,
      'output_folder': outputFolder,
      'file_formats': fileFormats,
      'total_size': totalSize,
      'initiated_by': initiatedBy,
      'created_at': createdAt.toIso8601String(),
      'updated_at': updatedAt.toIso8601String(),
    };
  }
}
