class AugmentationDetail {
  final String title;
  final DateTime timestamp;
  final String status;
  final int processedPhotos;
  final String duration;
  final String initiatedBy;
  final String startTime;
  final String endTime;
  final String successfulPhotos;
  final String failedPhotos;
  final List<String> techniques;
  final String inputFolder;
  final String outputFolder;
  final List<String> fileFormats;
  final String totalSize;

  AugmentationDetail({
    required this.title,
    required this.timestamp,
    required this.status,
    required this.processedPhotos,
    required this.duration,
    required this.initiatedBy,
    required this.startTime,
    required this.endTime,
    required this.successfulPhotos,
    required this.failedPhotos,
    required this.techniques,
    required this.inputFolder,
    required this.outputFolder,
    required this.fileFormats,
    required this.totalSize,
  });
}
