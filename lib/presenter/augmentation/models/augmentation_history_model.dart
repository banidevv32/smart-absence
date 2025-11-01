class AugmentationHistoryModel {
  final String studentName;
  final String studentId;
  final String avatarUrl;
  final String status;
  final int originalPhotos;
  final int augmentedPhotos;
  final double accuracy;
  final DateTime timestamp;
  final String duration;
  final String? note;
  final String className;

  AugmentationHistoryModel({
    required this.studentName,
    required this.studentId,
    required this.avatarUrl,
    required this.status,
    required this.originalPhotos,
    required this.augmentedPhotos,
    required this.accuracy,
    required this.timestamp,
    required this.duration,
    this.note,
    required this.className,
  });

  factory AugmentationHistoryModel.fromJson(Map<String, dynamic> json) {
    return AugmentationHistoryModel(
      studentName: json['student_name'],
      studentId: json['student_id'],
      avatarUrl: json['avatar_url'],
      status: json['status'],
      originalPhotos: json['original_photos'],
      augmentedPhotos: json['augmented_photos'],
      accuracy: json['accuracy'].toDouble(),
      timestamp: DateTime.parse(json['timestamp']),
      duration: json['duration'],
      note: json['note'],
      className: json['class_name'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'student_name': studentName,
      'student_id': studentId,
      'avatar_url': avatarUrl,
      'status': status,
      'original_photos': originalPhotos,
      'augmented_photos': augmentedPhotos,
      'accuracy': accuracy,
      'timestamp': timestamp.toIso8601String(),
      'duration': duration,
      'note': note,
      'class_name': className,
    };
  }
}

class AugmentationSummaryModel {
  final int totalStudents;
  final int successfulAugmentations;
  final int needsReview;

  AugmentationSummaryModel({
    required this.totalStudents,
    required this.successfulAugmentations,
    required this.needsReview,
  });

  factory AugmentationSummaryModel.fromJson(Map<String, dynamic> json) {
    return AugmentationSummaryModel(
      totalStudents: json['total_students'],
      successfulAugmentations: json['successful_augmentations'],
      needsReview: json['needs_review'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'total_students': totalStudents,
      'successful_augmentations': successfulAugmentations,
      'needs_review': needsReview,
    };
  }
}
