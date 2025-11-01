import 'package:dartz/dartz.dart';
import '../entities/augmentation_session_entity.dart';
import '../entities/augmentation_photo_entity.dart';
import '../entities/augmentation_technique_entity.dart';
import '../entities/augmentation_analytics_entity.dart';
import '../failures/failure.dart';

abstract class IAugmentationRepository {
  // Session Management
  Future<Either<Failure, AugmentationSessionEntity>> createSession({
    required String userId,
    required String studentId,
    required String studentName,
    required String className,
    required List<String> originalPhotoUrls,
    required List<String> techniques,
    required String resolution,
    required String outputFormat,
    String? notes,
    String? initiatedBy,
  });

  Future<Either<Failure, AugmentationSessionEntity>> getSessionById(
      String sessionId);

  Future<Either<Failure, List<AugmentationSessionEntity>>> getSessionsByUser({
    required String userId,
    DateTime? startDate,
    DateTime? endDate,
    String? status,
    int? limit,
    int? offset,
  });

  Future<Either<Failure, List<AugmentationSessionEntity>>> getSessionsByClass({
    required String classId,
    DateTime? startDate,
    DateTime? endDate,
    String? status,
    int? limit,
    int? offset,
  });

  Future<Either<Failure, AugmentationSessionEntity>> updateSessionStatus({
    required String sessionId,
    required String status,
    String? errorMessage,
    int? augmentedPhotoCount,
    double? accuracy,
    String? duration,
  });

  Future<Either<Failure, Unit>> deleteSession(String sessionId);

  // Photo Management
  Future<Either<Failure, AugmentationPhotoEntity>> createAugmentedPhoto({
    required String sessionId,
    required String originalPhotoUrl,
    required String augmentedPhotoUrl,
    required String technique,
    required String description,
    required Map<String, dynamic> parameters,
    required int fileSize,
    required String fileFormat,
    required String resolution,
    required double quality,
  });

  Future<Either<Failure, List<AugmentationPhotoEntity>>> getPhotosBySession(
      String sessionId);

  Future<Either<Failure, AugmentationPhotoEntity>> updatePhotoStatus({
    required String photoId,
    required String status,
    String? errorMessage,
  });

  Future<Either<Failure, Unit>> deletePhoto(String photoId);

  // Technique Management
  Future<Either<Failure, List<AugmentationTechniqueEntity>>> getAllTechniques();

  Future<Either<Failure, List<AugmentationTechniqueEntity>>>
      getTechniquesByCategory(String category);

  Future<Either<Failure, AugmentationTechniqueEntity>> getTechniqueById(
      String techniqueId);

  Future<Either<Failure, AugmentationTechniqueEntity>> createTechnique({
    required String name,
    required String displayName,
    required String description,
    required String category,
    required Map<String, dynamic> defaultParameters,
    required List<String> supportedFormats,
    required int minResolution,
    required int maxResolution,
    required double processingTime,
  });

  Future<Either<Failure, AugmentationTechniqueEntity>> updateTechnique({
    required String techniqueId,
    String? name,
    String? displayName,
    String? description,
    String? category,
    Map<String, dynamic>? defaultParameters,
    List<String>? supportedFormats,
    int? minResolution,
    int? maxResolution,
    double? processingTime,
    bool? isActive,
  });

  Future<Either<Failure, Unit>> deleteTechnique(String techniqueId);

  // Analytics
  Future<Either<Failure, AugmentationAnalyticsEntity>> getAnalyticsByUser({
    required String userId,
    required String classId,
    required DateTime date,
  });

  Future<Either<Failure, List<AugmentationAnalyticsEntity>>>
      getAnalyticsByClass({
    required String classId,
    required DateTime startDate,
    required DateTime endDate,
  });

  Future<Either<Failure, Map<String, dynamic>>> getAugmentationSummary({
    String? classId,
    DateTime? startDate,
    DateTime? endDate,
  });

  Future<Either<Failure, List<Map<String, dynamic>>>> getTechniqueUsageStats({
    String? classId,
    DateTime? startDate,
    DateTime? endDate,
  });

  // Batch Operations
  Future<Either<Failure, List<AugmentationPhotoEntity>>> createBatchPhotos({
    required String sessionId,
    required List<Map<String, dynamic>> photoData,
  });

  Future<Either<Failure, Unit>> updateBatchPhotoStatus({
    required List<String> photoIds,
    required String status,
    String? errorMessage,
  });

  // File Management
  Future<Either<Failure, String>> uploadPhoto({
    required String filePath,
    required String sessionId,
    required String photoType, // 'original' or 'augmented'
  });

  Future<Either<Failure, Unit>> deletePhotoFile(String photoUrl);

  Future<Either<Failure, String>> generateDownloadUrl(String photoUrl);

  // Validation
  Future<Either<Failure, bool>> validatePhotoFormat(String filePath);

  Future<Either<Failure, bool>> validatePhotoResolution({
    required String filePath,
    required String techniqueId,
  });

  Future<Either<Failure, Map<String, dynamic>>> validateSessionParameters({
    required List<String> photoUrls,
    required List<String> techniqueIds,
    required String resolution,
    required String outputFormat,
  });
}
