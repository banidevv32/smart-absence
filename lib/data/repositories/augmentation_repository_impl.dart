import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import '../../core/config/api_config.dart';
import '../../core/network/api_client.dart';
import '../../core/utils/logger.dart';
import '../../domain/entities/augmentation_session_entity.dart';
import '../../domain/entities/augmentation_photo_entity.dart';
import '../../domain/entities/augmentation_technique_entity.dart';
import '../../domain/entities/augmentation_analytics_entity.dart';
import '../../domain/failures/failure.dart';
import '../../domain/repositories/augmentation_repository.dart';
import '../models/augmentation_session_model.dart';
import '../models/augmentation_photo_model.dart';
import '../models/augmentation_technique_model.dart';
import '../models/augmentation_analytics_model.dart';

class AugmentationRepositoryImpl implements IAugmentationRepository {
  final ApiClient _apiClient;

  AugmentationRepositoryImpl(this._apiClient);

  @override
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
  }) async {
    try {
      Logger.info(
          'Creating augmentation session for user: $userId, student: $studentName, class: $className');

      final requestData = {
        'user_id': userId,
        'student_id': studentId,
        'student_name': studentName,
        'class_name': className,
        'original_photo_urls': originalPhotoUrls,
        'techniques': techniques,
        'resolution': resolution,
        'output_format': outputFormat,
        if (notes != null) 'notes': notes,
        if (initiatedBy != null) 'initiated_by': initiatedBy,
      };

      final response = await _apiClient.post(
        ApiConfig.augmentationSessions,
        data: requestData,
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
        final responseData = response.data;
        final sessionData =
            responseData['session'] ?? responseData['data'] ?? responseData;
        final session =
            AugmentationSessionModel.fromJson(sessionData).toEntity();
        Logger.info(
            'Augmentation session created successfully with ID: ${session.id}');
        return Right(session);
      } else {
        final errorMessage =
            response.data['message'] ?? 'Failed to create session';
        final errorCode = response.data['code'] ?? 'session_creation_failed';
        Logger.warning('Failed to create session: $errorMessage');
        return Left(Failure(message: errorMessage, code: errorCode));
      }
    } on DioException catch (e) {
      return _handleDioError(e);
    } catch (e) {
      Logger.error('Error in createSession: $e', error: e);
      debugPrint('Error in createSession: $e');
      return Left(
          Failure(message: 'Failed to create session', code: 'server_error'));
    }
  }

  @override
  Future<Either<Failure, AugmentationSessionEntity>> getSessionById(
      String sessionId) async {
    try {
      Logger.info('Fetching augmentation session: $sessionId');
      final response = await _apiClient.get(
        ApiConfig.augmentationSessionById(sessionId),
      );

      if (response.statusCode == 200) {
        final responseData = response.data;
        final sessionData =
            responseData['session'] ?? responseData['data'] ?? responseData;
        final session =
            AugmentationSessionModel.fromJson(sessionData).toEntity();
        return Right(session);
      } else {
        final errorMessage =
            response.data['message'] ?? 'Failed to fetch session';
        final errorCode = response.data['code'] ?? 'fetch_session_failed';
        Logger.warning('Failed to fetch session: $errorMessage');
        return Left(Failure(message: errorMessage, code: errorCode));
      }
    } on DioException catch (e) {
      return _handleDioError(e);
    } catch (e) {
      Logger.error('Error in getSessionById: $e', error: e);
      debugPrint('Error in getSessionById: $e');
      return Left(
          Failure(message: 'Failed to fetch session', code: 'server_error'));
    }
  }

  @override
  Future<Either<Failure, List<AugmentationSessionEntity>>> getSessionsByUser({
    required String userId,
    DateTime? startDate,
    DateTime? endDate,
    String? status,
    int? limit,
    int? offset,
  }) async {
    try {
      Logger.info('Fetching augmentation sessions for user: $userId');
      final queryParams = <String, dynamic>{
        'user_id': userId,
        if (startDate != null) 'start_date': startDate.toIso8601String(),
        if (endDate != null) 'end_date': endDate.toIso8601String(),
        if (status != null) 'status': status,
        if (limit != null) 'limit': limit,
        if (offset != null) 'offset': offset,
      };

      final response = await _apiClient.get(
        ApiConfig.augmentationSessionsByUser,
        queryParameters: queryParams,
      );

      if (response.statusCode == 200) {
        final responseData = response.data;
        final sessionsData =
            responseData['sessions'] ?? responseData['data'] ?? [];
        final sessions = (sessionsData as List)
            .map((json) => AugmentationSessionModel.fromJson(json).toEntity())
            .toList();
        Logger.info('Successfully fetched ${sessions.length} sessions');
        return Right(sessions);
      } else {
        final errorMessage =
            response.data['message'] ?? 'Failed to fetch sessions';
        final errorCode = response.data['code'] ?? 'fetch_sessions_failed';
        Logger.warning('Failed to fetch sessions: $errorMessage');
        return Left(Failure(message: errorMessage, code: errorCode));
      }
    } on DioException catch (e) {
      return _handleDioError(e);
    } catch (e) {
      Logger.error('Error in getSessionsByUser: $e', error: e);
      debugPrint('Error in getSessionsByUser: $e');
      return Left(
          Failure(message: 'Failed to fetch sessions', code: 'server_error'));
    }
  }

  @override
  Future<Either<Failure, List<AugmentationSessionEntity>>> getSessionsByClass({
    required String classId,
    DateTime? startDate,
    DateTime? endDate,
    String? status,
    int? limit,
    int? offset,
  }) async {
    try {
      Logger.info('Fetching augmentation sessions for class: $classId');
      final queryParams = <String, dynamic>{
        'class_id': classId,
        if (startDate != null) 'start_date': startDate.toIso8601String(),
        if (endDate != null) 'end_date': endDate.toIso8601String(),
        if (status != null) 'status': status,
        if (limit != null) 'limit': limit,
        if (offset != null) 'offset': offset,
      };

      final response = await _apiClient.get(
        ApiConfig.augmentationSessionsByClass,
        queryParameters: queryParams,
      );

      if (response.statusCode == 200) {
        final responseData = response.data;
        final sessionsData =
            responseData['sessions'] ?? responseData['data'] ?? [];
        final sessions = (sessionsData as List)
            .map((json) => AugmentationSessionModel.fromJson(json).toEntity())
            .toList();
        Logger.info('Successfully fetched ${sessions.length} sessions');
        return Right(sessions);
      } else {
        final errorMessage =
            response.data['message'] ?? 'Failed to fetch sessions';
        final errorCode = response.data['code'] ?? 'fetch_sessions_failed';
        Logger.warning('Failed to fetch sessions: $errorMessage');
        return Left(Failure(message: errorMessage, code: errorCode));
      }
    } on DioException catch (e) {
      return _handleDioError(e);
    } catch (e) {
      Logger.error('Error in getSessionsByClass: $e', error: e);
      debugPrint('Error in getSessionsByClass: $e');
      return Left(
          Failure(message: 'Failed to fetch sessions', code: 'server_error'));
    }
  }

  @override
  Future<Either<Failure, AugmentationSessionEntity>> updateSessionStatus({
    required String sessionId,
    required String status,
    String? errorMessage,
    int? augmentedPhotoCount,
    double? accuracy,
    String? duration,
  }) async {
    try {
      Logger.info('Updating augmentation session status: $sessionId');
      final requestData = <String, dynamic>{
        'status': status,
        if (errorMessage != null) 'error_message': errorMessage,
        if (augmentedPhotoCount != null)
          'augmented_photo_count': augmentedPhotoCount,
        if (accuracy != null) 'accuracy': accuracy,
        if (duration != null) 'duration': duration,
      };

      final response = await _apiClient.put(
        ApiConfig.augmentationSessionById(sessionId),
        data: requestData,
      );

      if (response.statusCode == 200) {
        final responseData = response.data;
        final sessionData =
            responseData['session'] ?? responseData['data'] ?? responseData;
        final session =
            AugmentationSessionModel.fromJson(sessionData).toEntity();
        Logger.info('Session status updated successfully');
        return Right(session);
      } else {
        final errorMessage =
            response.data['message'] ?? 'Failed to update session';
        final errorCode = response.data['code'] ?? 'update_session_failed';
        Logger.warning('Failed to update session: $errorMessage');
        return Left(Failure(message: errorMessage, code: errorCode));
      }
    } on DioException catch (e) {
      return _handleDioError(e);
    } catch (e) {
      Logger.error('Error in updateSessionStatus: $e', error: e);
      debugPrint('Error in updateSessionStatus: $e');
      return Left(
          Failure(message: 'Failed to update session', code: 'server_error'));
    }
  }

  @override
  Future<Either<Failure, Unit>> deleteSession(String sessionId) async {
    try {
      Logger.info('Deleting augmentation session: $sessionId');
      final response = await _apiClient.delete(
        ApiConfig.augmentationSessionById(sessionId),
      );

      if (response.statusCode == 200 || response.statusCode == 204) {
        Logger.info('Session deleted successfully');
        return const Right(unit);
      } else {
        final errorMessage =
            response.data['message'] ?? 'Failed to delete session';
        final errorCode = response.data['code'] ?? 'delete_session_failed';
        Logger.warning('Failed to delete session: $errorMessage');
        return Left(Failure(message: errorMessage, code: errorCode));
      }
    } on DioException catch (e) {
      return _handleDioError(e);
    } catch (e) {
      Logger.error('Error in deleteSession: $e', error: e);
      debugPrint('Error in deleteSession: $e');
      return Left(
          Failure(message: 'Failed to delete session', code: 'server_error'));
    }
  }

  @override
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
  }) async {
    try {
      Logger.info('Creating augmented photo for session: $sessionId');
      final requestData = {
        'session_id': sessionId,
        'original_photo_url': originalPhotoUrl,
        'augmented_photo_url': augmentedPhotoUrl,
        'technique': technique,
        'description': description,
        'parameters': parameters,
        'file_size': fileSize,
        'file_format': fileFormat,
        'resolution': resolution,
        'quality': quality,
      };

      final response = await _apiClient.post(
        ApiConfig.augmentationPhotos,
        data: requestData,
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
        final responseData = response.data;
        final photoData =
            responseData['photo'] ?? responseData['data'] ?? responseData;
        final photo = AugmentationPhotoModel.fromJson(photoData).toEntity();
        Logger.info(
            'Augmented photo created successfully with ID: ${photo.id}');
        return Right(photo);
      } else {
        final errorMessage =
            response.data['message'] ?? 'Failed to create photo';
        final errorCode = response.data['code'] ?? 'photo_creation_failed';
        Logger.warning('Failed to create photo: $errorMessage');
        return Left(Failure(message: errorMessage, code: errorCode));
      }
    } on DioException catch (e) {
      return _handleDioError(e);
    } catch (e) {
      Logger.error('Error in createAugmentedPhoto: $e', error: e);
      debugPrint('Error in createAugmentedPhoto: $e');
      return Left(
          Failure(message: 'Failed to create photo', code: 'server_error'));
    }
  }

  @override
  Future<Either<Failure, List<AugmentationPhotoEntity>>> getPhotosBySession(
      String sessionId) async {
    try {
      Logger.info('Fetching photos for session: $sessionId');
      final response = await _apiClient.get(
        ApiConfig.augmentationPhotosBySession,
        queryParameters: {'session_id': sessionId},
      );

      if (response.statusCode == 200) {
        final responseData = response.data;
        final photosData = responseData['photos'] ?? responseData['data'] ?? [];
        final photos = (photosData as List)
            .map((json) => AugmentationPhotoModel.fromJson(json).toEntity())
            .toList();
        return Right(photos);
      } else {
        final errorMessage =
            response.data['message'] ?? 'Failed to fetch photos';
        final errorCode = response.data['code'] ?? 'fetch_photos_failed';
        Logger.warning('Failed to fetch photos: $errorMessage');
        return Left(Failure(message: errorMessage, code: errorCode));
      }
    } on DioException catch (e) {
      return _handleDioError(e);
    } catch (e) {
      Logger.error('Error in getPhotosBySession: $e', error: e);
      debugPrint('Error in getPhotosBySession: $e');
      return Left(
          Failure(message: 'Failed to fetch photos', code: 'server_error'));
    }
  }

  @override
  Future<Either<Failure, AugmentationPhotoEntity>> updatePhotoStatus({
    required String photoId,
    required String status,
    String? errorMessage,
  }) async {
    try {
      Logger.info('Updating photo status: $photoId');
      final requestData = <String, dynamic>{
        'status': status,
        if (errorMessage != null) 'error_message': errorMessage,
      };

      final response = await _apiClient.put(
        ApiConfig.augmentationPhotoById(photoId),
        data: requestData,
      );

      if (response.statusCode == 200) {
        final responseData = response.data;
        final photoData =
            responseData['photo'] ?? responseData['data'] ?? responseData;
        final photo = AugmentationPhotoModel.fromJson(photoData).toEntity();
        return Right(photo);
      } else {
        final errorMessage =
            response.data['message'] ?? 'Failed to update photo';
        final errorCode = response.data['code'] ?? 'update_photo_failed';
        Logger.warning('Failed to update photo: $errorMessage');
        return Left(Failure(message: errorMessage, code: errorCode));
      }
    } on DioException catch (e) {
      return _handleDioError(e);
    } catch (e) {
      Logger.error('Error in updatePhotoStatus: $e', error: e);
      debugPrint('Error in updatePhotoStatus: $e');
      return Left(
          Failure(message: 'Failed to update photo', code: 'server_error'));
    }
  }

  @override
  Future<Either<Failure, Unit>> deletePhoto(String photoId) async {
    try {
      Logger.info('Deleting photo: $photoId');
      final response = await _apiClient.delete(
        ApiConfig.augmentationPhotoById(photoId),
      );

      if (response.statusCode == 200 || response.statusCode == 204) {
        Logger.info('Photo deleted successfully');
        return const Right(unit);
      } else {
        final errorMessage =
            response.data['message'] ?? 'Failed to delete photo';
        final errorCode = response.data['code'] ?? 'delete_photo_failed';
        Logger.warning('Failed to delete photo: $errorMessage');
        return Left(Failure(message: errorMessage, code: errorCode));
      }
    } on DioException catch (e) {
      return _handleDioError(e);
    } catch (e) {
      Logger.error('Error in deletePhoto: $e', error: e);
      debugPrint('Error in deletePhoto: $e');
      return Left(
          Failure(message: 'Failed to delete photo', code: 'server_error'));
    }
  }

  @override
  Future<Either<Failure, List<AugmentationTechniqueEntity>>>
      getAllTechniques() async {
    try {
      Logger.info('Fetching all augmentation techniques');
      final response = await _apiClient.get(
        ApiConfig.augmentationTechniques,
      );

      if (response.statusCode == 200) {
        final responseData = response.data;
        final techniquesData =
            responseData['techniques'] ?? responseData['data'] ?? [];
        final techniques = (techniquesData as List)
            .map((json) => AugmentationTechniqueModel.fromJson(json).toEntity())
            .where((t) => t.isActive)
            .toList();
        return Right(techniques);
      } else {
        final errorMessage =
            response.data['message'] ?? 'Failed to fetch techniques';
        final errorCode = response.data['code'] ?? 'fetch_techniques_failed';
        Logger.warning('Failed to fetch techniques: $errorMessage');
        return Left(Failure(message: errorMessage, code: errorCode));
      }
    } on DioException catch (e) {
      return _handleDioError(e);
    } catch (e) {
      Logger.error('Error in getAllTechniques: $e', error: e);
      debugPrint('Error in getAllTechniques: $e');
      return Left(
          Failure(message: 'Failed to fetch techniques', code: 'server_error'));
    }
  }

  @override
  Future<Either<Failure, List<AugmentationTechniqueEntity>>>
      getTechniquesByCategory(String category) async {
    try {
      Logger.info('Fetching techniques by category: $category');
      final response = await _apiClient.get(
        ApiConfig.augmentationTechniquesByCategory,
        queryParameters: {'category': category},
      );

      if (response.statusCode == 200) {
        final responseData = response.data;
        final techniquesData =
            responseData['techniques'] ?? responseData['data'] ?? [];
        final techniques = (techniquesData as List)
            .map((json) => AugmentationTechniqueModel.fromJson(json).toEntity())
            .where((t) => t.isActive)
            .toList();
        return Right(techniques);
      } else {
        final errorMessage =
            response.data['message'] ?? 'Failed to fetch techniques';
        final errorCode = response.data['code'] ?? 'fetch_techniques_failed';
        Logger.warning('Failed to fetch techniques: $errorMessage');
        return Left(Failure(message: errorMessage, code: errorCode));
      }
    } on DioException catch (e) {
      return _handleDioError(e);
    } catch (e) {
      Logger.error('Error in getTechniquesByCategory: $e', error: e);
      debugPrint('Error in getTechniquesByCategory: $e');
      return Left(
          Failure(message: 'Failed to fetch techniques', code: 'server_error'));
    }
  }

  @override
  Future<Either<Failure, AugmentationTechniqueEntity>> getTechniqueById(
      String techniqueId) async {
    try {
      Logger.info('Fetching technique: $techniqueId');
      final response = await _apiClient.get(
        ApiConfig.augmentationTechniqueById(techniqueId),
      );

      if (response.statusCode == 200) {
        final responseData = response.data;
        final techniqueData =
            responseData['technique'] ?? responseData['data'] ?? responseData;
        final technique =
            AugmentationTechniqueModel.fromJson(techniqueData).toEntity();
        return Right(technique);
      } else {
        final errorMessage =
            response.data['message'] ?? 'Failed to fetch technique';
        final errorCode = response.data['code'] ?? 'fetch_technique_failed';
        Logger.warning('Failed to fetch technique: $errorMessage');
        return Left(Failure(message: errorMessage, code: errorCode));
      }
    } on DioException catch (e) {
      return _handleDioError(e);
    } catch (e) {
      Logger.error('Error in getTechniqueById: $e', error: e);
      debugPrint('Error in getTechniqueById: $e');
      return Left(
          Failure(message: 'Failed to fetch technique', code: 'server_error'));
    }
  }

  @override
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
  }) async {
    try {
      Logger.info('Creating augmentation technique: $name');
      final requestData = {
        'name': name,
        'display_name': displayName,
        'description': description,
        'category': category,
        'default_parameters': defaultParameters,
        'supported_formats': supportedFormats,
        'min_resolution': minResolution,
        'max_resolution': maxResolution,
        'processing_time': processingTime,
      };

      final response = await _apiClient.post(
        ApiConfig.augmentationTechniques,
        data: requestData,
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
        final responseData = response.data;
        final techniqueData =
            responseData['technique'] ?? responseData['data'] ?? responseData;
        final technique =
            AugmentationTechniqueModel.fromJson(techniqueData).toEntity();
        return Right(technique);
      } else {
        final errorMessage =
            response.data['message'] ?? 'Failed to create technique';
        final errorCode = response.data['code'] ?? 'create_technique_failed';
        Logger.warning('Failed to create technique: $errorMessage');
        return Left(Failure(message: errorMessage, code: errorCode));
      }
    } on DioException catch (e) {
      return _handleDioError(e);
    } catch (e) {
      Logger.error('Error in createTechnique: $e', error: e);
      debugPrint('Error in createTechnique: $e');
      return Left(
          Failure(message: 'Failed to create technique', code: 'server_error'));
    }
  }

  @override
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
  }) async {
    try {
      Logger.info('Updating augmentation technique: $techniqueId');
      final requestData = <String, dynamic>{};
      if (name != null) requestData['name'] = name;
      if (displayName != null) requestData['display_name'] = displayName;
      if (description != null) requestData['description'] = description;
      if (category != null) requestData['category'] = category;
      if (defaultParameters != null)
        requestData['default_parameters'] = defaultParameters;
      if (supportedFormats != null)
        requestData['supported_formats'] = supportedFormats;
      if (minResolution != null) requestData['min_resolution'] = minResolution;
      if (maxResolution != null) requestData['max_resolution'] = maxResolution;
      if (processingTime != null)
        requestData['processing_time'] = processingTime;
      if (isActive != null) requestData['is_active'] = isActive;

      final response = await _apiClient.put(
        ApiConfig.augmentationTechniqueById(techniqueId),
        data: requestData,
      );

      if (response.statusCode == 200) {
        final responseData = response.data;
        final techniqueData =
            responseData['technique'] ?? responseData['data'] ?? responseData;
        final technique =
            AugmentationTechniqueModel.fromJson(techniqueData).toEntity();
        return Right(technique);
      } else {
        final errorMessage =
            response.data['message'] ?? 'Failed to update technique';
        final errorCode = response.data['code'] ?? 'update_technique_failed';
        Logger.warning('Failed to update technique: $errorMessage');
        return Left(Failure(message: errorMessage, code: errorCode));
      }
    } on DioException catch (e) {
      return _handleDioError(e);
    } catch (e) {
      Logger.error('Error in updateTechnique: $e', error: e);
      debugPrint('Error in updateTechnique: $e');
      return Left(
          Failure(message: 'Failed to update technique', code: 'server_error'));
    }
  }

  @override
  Future<Either<Failure, Unit>> deleteTechnique(String techniqueId) async {
    try {
      Logger.info('Deleting augmentation technique: $techniqueId');
      final response = await _apiClient.delete(
        ApiConfig.augmentationTechniqueById(techniqueId),
      );

      if (response.statusCode == 200 || response.statusCode == 204) {
        Logger.info('Technique deleted successfully');
        return const Right(unit);
      } else {
        final errorMessage =
            response.data['message'] ?? 'Failed to delete technique';
        final errorCode = response.data['code'] ?? 'delete_technique_failed';
        Logger.warning('Failed to delete technique: $errorMessage');
        return Left(Failure(message: errorMessage, code: errorCode));
      }
    } on DioException catch (e) {
      return _handleDioError(e);
    } catch (e) {
      Logger.error('Error in deleteTechnique: $e', error: e);
      debugPrint('Error in deleteTechnique: $e');
      return Left(
          Failure(message: 'Failed to delete technique', code: 'server_error'));
    }
  }

  @override
  Future<Either<Failure, AugmentationAnalyticsEntity>> getAnalyticsByUser({
    required String userId,
    required String classId,
    required DateTime date,
  }) async {
    try {
      Logger.info('Fetching analytics for user: $userId, class: $classId');
      final dateStr = date.toIso8601String().split('T')[0]; // YYYY-MM-DD format
      final response = await _apiClient.get(
        ApiConfig.augmentationAnalyticsByUser,
        queryParameters: {
          'user_id': userId,
          'class_id': classId,
          'date': dateStr,
        },
      );

      if (response.statusCode == 200) {
        final responseData = response.data;
        final analyticsData =
            responseData['analytics'] ?? responseData['data'] ?? responseData;
        final analytics =
            AugmentationAnalyticsModel.fromJson(analyticsData).toEntity();
        return Right(analytics);
      } else {
        final errorMessage =
            response.data['message'] ?? 'Failed to fetch analytics';
        final errorCode = response.data['code'] ?? 'fetch_analytics_failed';
        Logger.warning('Failed to fetch analytics: $errorMessage');
        return Left(Failure(message: errorMessage, code: errorCode));
      }
    } on DioException catch (e) {
      return _handleDioError(e);
    } catch (e) {
      Logger.error('Error in getAnalyticsByUser: $e', error: e);
      debugPrint('Error in getAnalyticsByUser: $e');
      return Left(
          Failure(message: 'Failed to fetch analytics', code: 'server_error'));
    }
  }

  @override
  Future<Either<Failure, List<AugmentationAnalyticsEntity>>>
      getAnalyticsByClass({
    required String classId,
    required DateTime startDate,
    required DateTime endDate,
  }) async {
    try {
      Logger.info('Fetching analytics for class: $classId');
      final startDateStr = startDate.toIso8601String().split('T')[0];
      final endDateStr = endDate.toIso8601String().split('T')[0];
      final response = await _apiClient.get(
        ApiConfig.augmentationAnalyticsByClass,
        queryParameters: {
          'class_id': classId,
          'start_date': startDateStr,
          'end_date': endDateStr,
        },
      );

      if (response.statusCode == 200) {
        final responseData = response.data;
        final analyticsData =
            responseData['analytics'] ?? responseData['data'] ?? [];
        final analytics = (analyticsData as List)
            .map((json) => AugmentationAnalyticsModel.fromJson(json).toEntity())
            .toList();
        return Right(analytics);
      } else {
        final errorMessage =
            response.data['message'] ?? 'Failed to fetch analytics';
        final errorCode = response.data['code'] ?? 'fetch_analytics_failed';
        Logger.warning('Failed to fetch analytics: $errorMessage');
        return Left(Failure(message: errorMessage, code: errorCode));
      }
    } on DioException catch (e) {
      return _handleDioError(e);
    } catch (e) {
      Logger.error('Error in getAnalyticsByClass: $e', error: e);
      debugPrint('Error in getAnalyticsByClass: $e');
      return Left(
          Failure(message: 'Failed to fetch analytics', code: 'server_error'));
    }
  }

  @override
  Future<Either<Failure, Map<String, dynamic>>> getAugmentationSummary({
    String? classId,
    DateTime? startDate,
    DateTime? endDate,
  }) async {
    try {
      Logger.info('Fetching augmentation summary');
      final queryParams = <String, dynamic>{};
      if (classId != null) queryParams['class_id'] = classId;
      if (startDate != null)
        queryParams['start_date'] = startDate.toIso8601String();
      if (endDate != null) queryParams['end_date'] = endDate.toIso8601String();

      final response = await _apiClient.get(
        ApiConfig.augmentationSummary,
        queryParameters: queryParams,
      );

      if (response.statusCode == 200) {
        final responseData = response.data;
        final summary = responseData['summary'] ?? responseData['data'] ?? {};
        return Right(Map<String, dynamic>.from(summary));
      } else {
        final errorMessage =
            response.data['message'] ?? 'Failed to fetch summary';
        final errorCode = response.data['code'] ?? 'fetch_summary_failed';
        Logger.warning('Failed to fetch summary: $errorMessage');
        return Left(Failure(message: errorMessage, code: errorCode));
      }
    } on DioException catch (e) {
      return _handleDioError(e);
    } catch (e) {
      Logger.error('Error in getAugmentationSummary: $e', error: e);
      debugPrint('Error in getAugmentationSummary: $e');
      return Left(
          Failure(message: 'Failed to fetch summary', code: 'server_error'));
    }
  }

  @override
  Future<Either<Failure, List<Map<String, dynamic>>>> getTechniqueUsageStats({
    String? classId,
    DateTime? startDate,
    DateTime? endDate,
  }) async {
    try {
      Logger.info('Fetching technique usage stats');
      final queryParams = <String, dynamic>{};
      if (classId != null) queryParams['class_id'] = classId;
      if (startDate != null)
        queryParams['start_date'] = startDate.toIso8601String();
      if (endDate != null) queryParams['end_date'] = endDate.toIso8601String();

      final response = await _apiClient.get(
        ApiConfig.augmentationTechniqueStats,
        queryParameters: queryParams,
      );

      if (response.statusCode == 200) {
        final responseData = response.data;
        final stats = responseData['stats'] ?? responseData['data'] ?? [];
        return Right(
            (stats as List).map((s) => Map<String, dynamic>.from(s)).toList());
      } else {
        final errorMessage =
            response.data['message'] ?? 'Failed to fetch stats';
        final errorCode = response.data['code'] ?? 'fetch_stats_failed';
        Logger.warning('Failed to fetch stats: $errorMessage');
        return Left(Failure(message: errorMessage, code: errorCode));
      }
    } on DioException catch (e) {
      return _handleDioError(e);
    } catch (e) {
      Logger.error('Error in getTechniqueUsageStats: $e', error: e);
      debugPrint('Error in getTechniqueUsageStats: $e');
      return Left(
          Failure(message: 'Failed to fetch stats', code: 'server_error'));
    }
  }

  @override
  Future<Either<Failure, List<AugmentationPhotoEntity>>> createBatchPhotos({
    required String sessionId,
    required List<Map<String, dynamic>> photoData,
  }) async {
    try {
      Logger.info('Creating batch photos for session: $sessionId');
      final requestData = {
        'session_id': sessionId,
        'photos': photoData
            .map((data) => {
                  'original_photo_url': data['originalPhotoUrl'] ?? '',
                  'augmented_photo_url': data['augmentedPhotoUrl'] ?? '',
                  'technique': data['technique'] ?? '',
                  'description': data['description'] ?? '',
                  'parameters': data['parameters'] ?? {},
                  'file_size': data['fileSize'] ?? 0,
                  'file_format': data['fileFormat'] ?? 'jpg',
                  'resolution': data['resolution'] ?? '1024x1024',
                  'quality': data['quality'] ?? 0.8,
                })
            .toList(),
      };

      final response = await _apiClient.post(
        ApiConfig.augmentationPhotosBatch,
        data: requestData,
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
        final responseData = response.data;
        final photosData = responseData['photos'] ?? responseData['data'] ?? [];
        final photos = (photosData as List)
            .map((json) => AugmentationPhotoModel.fromJson(json).toEntity())
            .toList();
        return Right(photos);
      } else {
        final errorMessage =
            response.data['message'] ?? 'Failed to create batch photos';
        final errorCode = response.data['code'] ?? 'batch_photos_failed';
        Logger.warning('Failed to create batch photos: $errorMessage');
        return Left(Failure(message: errorMessage, code: errorCode));
      }
    } on DioException catch (e) {
      return _handleDioError(e);
    } catch (e) {
      Logger.error('Error in createBatchPhotos: $e', error: e);
      debugPrint('Error in createBatchPhotos: $e');
      return Left(Failure(
          message: 'Failed to create batch photos', code: 'server_error'));
    }
  }

  @override
  Future<Either<Failure, Unit>> updateBatchPhotoStatus({
    required List<String> photoIds,
    required String status,
    String? errorMessage,
  }) async {
    try {
      Logger.info('Updating batch photo status for ${photoIds.length} photos');
      final requestData = {
        'photo_ids': photoIds,
        'status': status,
        if (errorMessage != null) 'error_message': errorMessage,
      };

      final response = await _apiClient.put(
        ApiConfig.augmentationPhotosBatchStatus,
        data: requestData,
      );

      if (response.statusCode == 200) {
        Logger.info('Batch photo status updated successfully');
        return const Right(unit);
      } else {
        final errorMessage =
            response.data['message'] ?? 'Failed to update batch photo status';
        final errorCode = response.data['code'] ?? 'update_batch_status_failed';
        Logger.warning('Failed to update batch photo status: $errorMessage');
        return Left(Failure(message: errorMessage, code: errorCode));
      }
    } on DioException catch (e) {
      return _handleDioError(e);
    } catch (e) {
      Logger.error('Error in updateBatchPhotoStatus: $e', error: e);
      debugPrint('Error in updateBatchPhotoStatus: $e');
      return Left(Failure(
          message: 'Failed to update batch photo status',
          code: 'server_error'));
    }
  }

  @override
  Future<Either<Failure, String>> uploadPhoto({
    required String filePath,
    required String sessionId,
    required String photoType,
  }) async {
    try {
      Logger.info('Uploading photo: $filePath for session: $sessionId');
      final formData = FormData.fromMap({
        'file': await MultipartFile.fromFile(filePath),
        'session_id': sessionId,
        'photo_type': photoType,
      });

      final response = await _apiClient.post(
        ApiConfig.augmentationUploadPhoto,
        data: formData,
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
        final responseData = response.data;
        final url = responseData['url'] ?? responseData['data'];
        return Right(url.toString());
      } else {
        final errorMessage =
            response.data['message'] ?? 'Failed to upload photo';
        final errorCode = response.data['code'] ?? 'upload_failed';
        Logger.warning('Failed to upload photo: $errorMessage');
        return Left(Failure(message: errorMessage, code: errorCode));
      }
    } on DioException catch (e) {
      return _handleDioError(e);
    } catch (e) {
      Logger.error('Error in uploadPhoto: $e', error: e);
      debugPrint('Error in uploadPhoto: $e');
      return Left(
          Failure(message: 'Failed to upload photo', code: 'server_error'));
    }
  }

  @override
  Future<Either<Failure, Unit>> deletePhotoFile(String photoUrl) async {
    try {
      Logger.info('Deleting photo file: $photoUrl');
      final response = await _apiClient.delete(
        ApiConfig.augmentationDeletePhoto,
        queryParameters: {'photo_url': photoUrl},
      );

      if (response.statusCode == 200 || response.statusCode == 204) {
        Logger.info('Photo file deleted successfully');
        return const Right(unit);
      } else {
        final errorMessage =
            response.data['message'] ?? 'Failed to delete photo file';
        final errorCode = response.data['code'] ?? 'delete_file_failed';
        Logger.warning('Failed to delete photo file: $errorMessage');
        return Left(Failure(message: errorMessage, code: errorCode));
      }
    } on DioException catch (e) {
      return _handleDioError(e);
    } catch (e) {
      Logger.error('Error in deletePhotoFile: $e', error: e);
      debugPrint('Error in deletePhotoFile: $e');
      return Left(Failure(
          message: 'Failed to delete photo file', code: 'server_error'));
    }
  }

  @override
  Future<Either<Failure, String>> generateDownloadUrl(String photoUrl) async {
    try {
      Logger.info('Generating download URL for: $photoUrl');
      final response = await _apiClient.get(
        ApiConfig.augmentationDownloadUrl,
        queryParameters: {'photo_url': photoUrl},
      );

      if (response.statusCode == 200) {
        final responseData = response.data;
        final downloadUrl =
            responseData['download_url'] ?? responseData['data'];
        return Right(downloadUrl.toString());
      } else {
        final errorMessage =
            response.data['message'] ?? 'Failed to generate download URL';
        final errorCode = response.data['code'] ?? 'download_url_failed';
        Logger.warning('Failed to generate download URL: $errorMessage');
        return Left(Failure(message: errorMessage, code: errorCode));
      }
    } on DioException catch (e) {
      return _handleDioError(e);
    } catch (e) {
      Logger.error('Error in generateDownloadUrl: $e', error: e);
      debugPrint('Error in generateDownloadUrl: $e');
      return Left(Failure(
          message: 'Failed to generate download URL', code: 'server_error'));
    }
  }

  @override
  Future<Either<Failure, bool>> validatePhotoFormat(String filePath) async {
    try {
      Logger.info('Validating photo format: $filePath');
      final response = await _apiClient.post(
        ApiConfig.augmentationValidateFormat,
        data: {'file_path': filePath},
      );

      if (response.statusCode == 200) {
        final responseData = response.data;
        final isValid =
            responseData['is_valid'] ?? responseData['data'] ?? false;
        return Right(isValid as bool);
      } else {
        final errorMessage =
            response.data['message'] ?? 'Failed to validate photo format';
        final errorCode = response.data['code'] ?? 'validate_format_failed';
        Logger.warning('Failed to validate photo format: $errorMessage');
        return Left(Failure(message: errorMessage, code: errorCode));
      }
    } on DioException catch (e) {
      return _handleDioError(e);
    } catch (e) {
      Logger.error('Error in validatePhotoFormat: $e', error: e);
      debugPrint('Error in validatePhotoFormat: $e');
      return Left(Failure(
          message: 'Failed to validate photo format', code: 'server_error'));
    }
  }

  @override
  Future<Either<Failure, bool>> validatePhotoResolution({
    required String filePath,
    required String techniqueId,
  }) async {
    try {
      Logger.info(
          'Validating photo resolution: $filePath for technique: $techniqueId');
      final response = await _apiClient.post(
        ApiConfig.augmentationValidateResolution,
        data: {
          'file_path': filePath,
          'technique_id': techniqueId,
        },
      );

      if (response.statusCode == 200) {
        final responseData = response.data;
        final isValid =
            responseData['is_valid'] ?? responseData['data'] ?? false;
        return Right(isValid as bool);
      } else {
        final errorMessage =
            response.data['message'] ?? 'Failed to validate photo resolution';
        final errorCode = response.data['code'] ?? 'validate_resolution_failed';
        Logger.warning('Failed to validate photo resolution: $errorMessage');
        return Left(Failure(message: errorMessage, code: errorCode));
      }
    } on DioException catch (e) {
      return _handleDioError(e);
    } catch (e) {
      Logger.error('Error in validatePhotoResolution: $e', error: e);
      debugPrint('Error in validatePhotoResolution: $e');
      return Left(Failure(
          message: 'Failed to validate photo resolution',
          code: 'server_error'));
    }
  }

  @override
  Future<Either<Failure, Map<String, dynamic>>> validateSessionParameters({
    required List<String> photoUrls,
    required List<String> techniqueIds,
    required String resolution,
    required String outputFormat,
  }) async {
    try {
      Logger.info('Validating session parameters');
      final response = await _apiClient.post(
        ApiConfig.augmentationValidateSession,
        data: {
          'photo_urls': photoUrls,
          'technique_ids': techniqueIds,
          'resolution': resolution,
          'output_format': outputFormat,
        },
      );

      if (response.statusCode == 200) {
        final responseData = response.data;
        final validation =
            responseData['validation'] ?? responseData['data'] ?? responseData;
        return Right(Map<String, dynamic>.from(validation));
      } else {
        final errorMessage =
            response.data['message'] ?? 'Failed to validate session parameters';
        final errorCode = response.data['code'] ?? 'validate_session_failed';
        Logger.warning('Failed to validate session parameters: $errorMessage');
        return Left(Failure(message: errorMessage, code: errorCode));
      }
    } on DioException catch (e) {
      return _handleDioError(e);
    } catch (e) {
      Logger.error('Error in validateSessionParameters: $e', error: e);
      debugPrint('Error in validateSessionParameters: $e');
      return Left(Failure(
          message: 'Failed to validate session parameters',
          code: 'server_error'));
    }
  }

  // Helper method for error handling
  Either<Failure, T> _handleDioError<T>(DioException error) {
    Logger.error('DioException: ${error.message}', error: error);

    if (error.response != null) {
      final statusCode = error.response!.statusCode;
      final responseData = error.response!.data;

      final errorMessage = responseData['message'] ??
          responseData['error'] ??
          _getDefaultErrorMessage(statusCode);
      final errorCode =
          responseData['code'] ?? _getDefaultErrorCode(statusCode);

      switch (statusCode) {
        case 400:
          return Left(Failure(
            message: errorMessage,
            code: errorCode,
            details: responseData['details'],
          ));
        case 401:
          return Left(Failure(
            message: errorMessage,
            code: 'unauthorized',
            details: 'Invalid credentials or token expired',
          ));
        case 403:
          return Left(Failure(
            message: errorMessage,
            code: 'forbidden',
            details: 'Access denied',
          ));
        case 404:
          return Left(Failure(
            message: errorMessage,
            code: 'not_found',
            details: 'Resource not found',
          ));
        case 409:
          return Left(Failure(
            message: errorMessage,
            code: 'conflict',
            details: responseData['details'],
          ));
        case 422:
          return Left(Failure(
            message: errorMessage,
            code: 'validation_error',
            details: responseData['details'],
            metadata: responseData['errors'],
          ));
        case 500:
        case 502:
        case 503:
          return Left(Failure(
            message: errorMessage,
            code: 'server_error',
            details: 'Server error occurred',
          ));
        default:
          return Left(Failure(
            message: errorMessage,
            code: errorCode,
            details: 'HTTP $statusCode',
          ));
      }
    } else if (error.type == DioExceptionType.connectionTimeout ||
        error.type == DioExceptionType.receiveTimeout ||
        error.type == DioExceptionType.sendTimeout) {
      return Left(Failure(
        message: 'Connection timeout. Please check your internet connection.',
        code: 'timeout',
      ));
    } else if (error.type == DioExceptionType.connectionError) {
      return Left(Failure(
        message: 'No internet connection. Please check your network.',
        code: 'network_error',
      ));
    } else {
      return Left(Failure(
        message: error.message ?? 'An unexpected error occurred',
        code: 'unknown_error',
      ));
    }
  }

  String _getDefaultErrorMessage(int? statusCode) {
    switch (statusCode) {
      case 400:
        return 'Bad request';
      case 401:
        return 'Unauthorized';
      case 403:
        return 'Forbidden';
      case 404:
        return 'Not found';
      case 409:
        return 'Conflict';
      case 422:
        return 'Validation error';
      case 500:
        return 'Internal server error';
      case 502:
        return 'Bad gateway';
      case 503:
        return 'Service unavailable';
      default:
        return 'An error occurred';
    }
  }

  String _getDefaultErrorCode(int? statusCode) {
    switch (statusCode) {
      case 400:
        return 'bad_request';
      case 401:
        return 'unauthorized';
      case 403:
        return 'forbidden';
      case 404:
        return 'not_found';
      case 409:
        return 'conflict';
      case 422:
        return 'validation_error';
      case 500:
      case 502:
      case 503:
        return 'server_error';
      default:
        return 'unknown_error';
    }
  }
}
