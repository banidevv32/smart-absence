import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import '../../core/config/api_config.dart';
import '../../core/network/api_client.dart';
import '../../core/utils/logger.dart';
import '../../domain/entities/user_entity.dart';
import '../../domain/entities/teacher_attendance_entity.dart';
import '../../domain/entities/teacher_class_entity.dart';
import '../../domain/entities/teacher_analytics_entity.dart';
import '../../domain/failures/failure.dart';
import '../../domain/repositories/teacher_repository.dart';
import '../models/teacher_attendance_model.dart';
import '../models/teacher_class_model.dart';
import '../models/teacher_analytics_model.dart';
import '../models/user_model.dart';

class TeacherRepositoryImpl implements ITeacherRepository {
  final ApiClient _apiClient;

  TeacherRepositoryImpl(this._apiClient);

  @override
  Future<Either<Failure, UserEntity>> getTeacherById(String teacherId) async {
    try {
      Logger.info('Getting teacher by ID: $teacherId');
      final response = await _apiClient.get(
        ApiConfig.teacherById(teacherId),
      );

      if (response.statusCode == 200) {
        final responseData = response.data;
        final teacherData =
            responseData['teacher'] ?? responseData['data'] ?? responseData;

        final teacher = UserModel.fromJson(teacherData).toDomain();
        Logger.info('Successfully retrieved teacher: ${teacher.name}');
        return right(teacher);
      } else {
        final errorMessage = response.data['message'] ?? 'Teacher not found';
        final errorCode = response.data['code'] ?? 'teacher_not_found';
        Logger.warning('Teacher not found: $teacherId');
        return left(Failure(message: errorMessage, code: errorCode));
      }
    } on DioException catch (e) {
      return _handleDioError(e);
    } catch (e) {
      Logger.error('Error in getTeacherById: $e', error: e);
      debugPrint('Error in getTeacherById: $e');
      return left(Failure(
        message: 'Failed to get teacher',
        code: 'server_error',
      ));
    }
  }

  @override
  Future<Either<Failure, UserEntity>> getTeacherByUserId(String userId) async {
    try {
      Logger.info('Getting teacher by user ID: $userId');
      final response = await _apiClient.get(
        ApiConfig.teacherByUserId,
        queryParameters: {'user_id': userId},
      );

      if (response.statusCode == 200) {
        final responseData = response.data;
        final teacherData =
            responseData['teacher'] ?? responseData['data'] ?? responseData;

        final teacher = UserModel.fromJson(teacherData).toDomain();
        return right(teacher);
      } else {
        final errorMessage = response.data['message'] ?? 'Teacher not found';
        final errorCode = response.data['code'] ?? 'teacher_not_found';
        Logger.warning('Teacher not found by user ID: $userId');
        return left(Failure(message: errorMessage, code: errorCode));
      }
    } on DioException catch (e) {
      return _handleDioError(e);
    } catch (e) {
      Logger.error('Error in getTeacherByUserId: $e', error: e);
      debugPrint('Error in getTeacherByUserId: $e');
      return left(Failure(
        message: 'Failed to get teacher by user ID',
        code: 'server_error',
      ));
    }
  }

  @override
  Future<Either<Failure, List<UserEntity>>> getAllTeachers() async {
    try {
      Logger.info('Fetching all teachers');
      final response = await _apiClient.get(
        ApiConfig.teachers,
      );

      if (response.statusCode == 200) {
        final responseData = response.data;
        final teachersData =
            responseData['teachers'] ?? responseData['data'] ?? [];

        final teachers = (teachersData as List)
            .map((json) => UserModel.fromJson(json).toDomain())
            .toList();

        Logger.info('Successfully fetched ${teachers.length} teachers');
        return right(teachers);
      } else {
        final errorMessage =
            response.data['message'] ?? 'Failed to get teachers';
        final errorCode = response.data['code'] ?? 'fetch_teachers_failed';
        Logger.warning('Failed to fetch teachers: $errorMessage');
        return left(Failure(message: errorMessage, code: errorCode));
      }
    } on DioException catch (e) {
      return _handleDioError(e);
    } catch (e) {
      Logger.error('Error in getAllTeachers: $e', error: e);
      debugPrint('Error in getAllTeachers: $e');
      return left(Failure(
        message: 'Failed to get teachers',
        code: 'server_error',
      ));
    }
  }

  @override
  Future<Either<Failure, List<UserEntity>>> getTeachersByDepartment(
      String department) async {
    try {
      Logger.info('Fetching teachers by department: $department');
      final response = await _apiClient.get(
        ApiConfig.teachersByDepartment,
        queryParameters: {'department': department},
      );

      if (response.statusCode == 200) {
        final responseData = response.data;
        final teachersData =
            responseData['teachers'] ?? responseData['data'] ?? [];

        final teachers = (teachersData as List)
            .map((json) => UserModel.fromJson(json).toDomain())
            .toList();

        Logger.info(
            'Successfully fetched ${teachers.length} teachers from department: $department');
        return right(teachers);
      } else {
        final errorMessage =
            response.data['message'] ?? 'Failed to get teachers by department';
        final errorCode =
            response.data['code'] ?? 'fetch_teachers_by_department_failed';
        Logger.warning('Failed to fetch teachers by department: $errorMessage');
        return left(Failure(message: errorMessage, code: errorCode));
      }
    } on DioException catch (e) {
      return _handleDioError(e);
    } catch (e) {
      Logger.error('Error in getTeachersByDepartment: $e', error: e);
      debugPrint('Error in getTeachersByDepartment: $e');
      return left(Failure(
        message: 'Failed to get teachers by department',
        code: 'server_error',
      ));
    }
  }

  @override
  Future<Either<Failure, UserEntity>> createTeacher({
    required String userId,
    required String employeeId,
    required String name,
    required String email,
    required String phone,
    String? photoUrl,
    required String department,
    required String position,
    required String qualification,
    required DateTime joinDate,
  }) async {
    try {
      Logger.info('Creating teacher: $name');
      final response = await _apiClient.post(
        ApiConfig.teachers,
        data: {
          'user_id': userId,
          'employee_id': employeeId,
          'name': name,
          'email': email,
          'phone': phone,
          if (photoUrl != null) 'photo_url': photoUrl,
          'department': department,
          'position': position,
          'qualification': qualification,
          'join_date': joinDate.toIso8601String(),
        },
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
        final responseData = response.data;
        final teacherData =
            responseData['teacher'] ?? responseData['data'] ?? responseData;

        final teacher = UserModel.fromJson(teacherData).toDomain();
        Logger.info('Teacher created successfully: ${teacher.id}');
        return right(teacher);
      } else {
        final errorMessage =
            response.data['message'] ?? 'Failed to create teacher';
        final errorCode = response.data['code'] ?? 'create_teacher_failed';
        Logger.warning('Failed to create teacher: $errorMessage');
        return left(Failure(message: errorMessage, code: errorCode));
      }
    } on DioException catch (e) {
      return _handleDioError(e);
    } catch (e) {
      Logger.error('Error in createTeacher: $e', error: e);
      debugPrint('Error in createTeacher: $e');
      return left(Failure(
        message: 'Failed to create teacher',
        code: 'server_error',
      ));
    }
  }

  @override
  Future<Either<Failure, UserEntity>> updateTeacher({
    required String teacherId,
    String? employeeId,
    String? name,
    String? email,
    String? phone,
    String? photoUrl,
    String? department,
    String? position,
    String? qualification,
    bool? isActive,
  }) async {
    try {
      Logger.info('Updating teacher: $teacherId');
      final updateData = <String, dynamic>{};
      if (employeeId != null) updateData['employee_id'] = employeeId;
      if (name != null) updateData['name'] = name;
      if (email != null) updateData['email'] = email;
      if (phone != null) updateData['phone'] = phone;
      if (photoUrl != null) updateData['photo_url'] = photoUrl;
      if (department != null) updateData['department'] = department;
      if (position != null) updateData['position'] = position;
      if (qualification != null) updateData['qualification'] = qualification;
      if (isActive != null) updateData['is_active'] = isActive;

      final response = await _apiClient.put(
        ApiConfig.teacherById(teacherId),
        data: updateData,
      );

      if (response.statusCode == 200) {
        final responseData = response.data;
        final teacherData =
            responseData['teacher'] ?? responseData['data'] ?? responseData;

        final teacher = UserModel.fromJson(teacherData).toDomain();
        Logger.info('Teacher updated successfully: $teacherId');
        return right(teacher);
      } else {
        final errorMessage =
            response.data['message'] ?? 'Failed to update teacher';
        final errorCode = response.data['code'] ?? 'update_teacher_failed';
        Logger.warning('Failed to update teacher: $errorMessage');
        return left(Failure(message: errorMessage, code: errorCode));
      }
    } on DioException catch (e) {
      return _handleDioError(e);
    } catch (e) {
      Logger.error('Error in updateTeacher: $e', error: e);
      debugPrint('Error in updateTeacher: $e');
      return left(Failure(
        message: 'Failed to update teacher',
        code: 'server_error',
      ));
    }
  }

  @override
  Future<Either<Failure, Unit>> deleteTeacher(String teacherId) async {
    try {
      Logger.info('Deleting teacher: $teacherId');
      final response = await _apiClient.delete(
        ApiConfig.teacherById(teacherId),
      );

      if (response.statusCode == 200 || response.statusCode == 204) {
        Logger.info('Teacher deleted successfully: $teacherId');
        return right(unit);
      } else {
        final errorMessage =
            response.data['message'] ?? 'Failed to delete teacher';
        final errorCode = response.data['code'] ?? 'delete_teacher_failed';
        Logger.warning('Failed to delete teacher: $errorMessage');
        return left(Failure(message: errorMessage, code: errorCode));
      }
    } on DioException catch (e) {
      return _handleDioError(e);
    } catch (e) {
      Logger.error('Error in deleteTeacher: $e', error: e);
      debugPrint('Error in deleteTeacher: $e');
      return left(Failure(
        message: 'Failed to delete teacher',
        code: 'server_error',
      ));
    }
  }

  // Teacher Attendance Management
  @override
  Future<Either<Failure, TeacherAttendanceEntity>> checkIn({
    required String teacherId,
    required DateTime checkInTime,
    double? latitude,
    double? longitude,
    String? locationName,
    String? notes,
    String? faceId,
    Map<String, dynamic>? deviceInfo,
  }) async {
    try {
      Logger.info('Teacher check-in attempt for ID: $teacherId');
      final response = await _apiClient.post(
        ApiConfig.teacherAttendanceCheckIn,
        data: {
          'teacher_id': teacherId,
          'check_in_time': checkInTime.toIso8601String(),
          if (latitude != null) 'latitude': latitude,
          if (longitude != null) 'longitude': longitude,
          if (locationName != null) 'location_name': locationName,
          if (notes != null) 'notes': notes,
          if (faceId != null) 'face_id': faceId,
          if (deviceInfo != null) 'device_info': deviceInfo,
        },
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
        final responseData = response.data;
        final attendanceData =
            responseData['attendance'] ?? responseData['data'] ?? responseData;

        final attendance =
            TeacherAttendanceModel.fromJson(attendanceData).toDomain();
        Logger.info('Teacher check-in successful for ID: $teacherId');
        return right(attendance);
      } else {
        final errorMessage = response.data['message'] ?? 'Failed to check in';
        final errorCode = response.data['code'] ?? 'check_in_failed';
        Logger.warning('Check-in failed: $errorMessage');
        return left(Failure(message: errorMessage, code: errorCode));
      }
    } on DioException catch (e) {
      return _handleDioError(e);
    } catch (e) {
      Logger.error('Error in checkIn: $e', error: e);
      debugPrint('Error in checkIn: $e');
      return left(Failure(
        message: 'Failed to check in',
        code: 'server_error',
      ));
    }
  }

  @override
  Future<Either<Failure, TeacherAttendanceEntity>> checkOut({
    required String attendanceId,
    required DateTime checkOutTime,
    String? notes,
  }) async {
    try {
      Logger.info('Teacher check-out for attendance ID: $attendanceId');
      final response = await _apiClient.post(
        ApiConfig.teacherAttendanceCheckOut,
        data: {
          'attendance_id': attendanceId,
          'check_out_time': checkOutTime.toIso8601String(),
          if (notes != null) 'notes': notes,
        },
      );

      if (response.statusCode == 200) {
        final responseData = response.data;
        final attendanceData =
            responseData['attendance'] ?? responseData['data'] ?? responseData;

        final attendance =
            TeacherAttendanceModel.fromJson(attendanceData).toDomain();
        Logger.info(
            'Teacher check-out successful for attendance ID: $attendanceId');
        return right(attendance);
      } else {
        final errorMessage = response.data['message'] ?? 'Failed to check out';
        final errorCode = response.data['code'] ?? 'check_out_failed';
        Logger.warning('Check-out failed: $errorMessage');
        return left(Failure(message: errorMessage, code: errorCode));
      }
    } on DioException catch (e) {
      return _handleDioError(e);
    } catch (e) {
      Logger.error('Error in checkOut: $e', error: e);
      debugPrint('Error in checkOut: $e');
      return left(Failure(
        message: 'Failed to check out',
        code: 'server_error',
      ));
    }
  }

  @override
  Future<Either<Failure, TeacherAttendanceEntity>> getTodayAttendance(
      String teacherId) async {
    try {
      Logger.info('Getting today\'s attendance for teacher: $teacherId');
      final response = await _apiClient.get(
        ApiConfig.teacherAttendanceToday,
        queryParameters: {'teacher_id': teacherId},
      );

      if (response.statusCode == 200) {
        final responseData = response.data;
        final attendanceData =
            responseData['attendance'] ?? responseData['data'] ?? responseData;

        final attendance =
            TeacherAttendanceModel.fromJson(attendanceData).toDomain();
        return right(attendance);
      } else {
        final errorMessage =
            response.data['message'] ?? 'No attendance record found for today';
        final errorCode = response.data['code'] ?? 'not_found';
        Logger.warning('No attendance found for today: $errorMessage');
        return left(Failure(message: errorMessage, code: errorCode));
      }
    } on DioException catch (e) {
      return _handleDioError(e);
    } catch (e) {
      Logger.error('Error in getTodayAttendance: $e', error: e);
      debugPrint('Error in getTodayAttendance: $e');
      return left(Failure(
        message: 'Failed to get today\'s attendance',
        code: 'server_error',
      ));
    }
  }

  @override
  Future<Either<Failure, List<TeacherAttendanceEntity>>> getAttendanceHistory({
    required String teacherId,
    DateTime? startDate,
    DateTime? endDate,
    String? status,
    int? limit,
    int? offset,
  }) async {
    try {
      Logger.info('Getting attendance history for teacher: $teacherId');
      final queryParams = <String, dynamic>{
        'teacher_id': teacherId,
      };
      if (startDate != null) {
        queryParams['start_date'] = startDate.toIso8601String();
      }
      if (endDate != null) {
        queryParams['end_date'] = endDate.toIso8601String();
      }
      if (status != null) {
        queryParams['status'] = status;
      }
      if (limit != null) {
        queryParams['limit'] = limit;
      }
      if (offset != null) {
        queryParams['offset'] = offset;
      }

      final response = await _apiClient.get(
        ApiConfig.teacherAttendanceHistory,
        queryParameters: queryParams,
      );

      if (response.statusCode == 200) {
        final responseData = response.data;
        final attendancesData =
            responseData['attendances'] ?? responseData['data'] ?? [];

        final attendances = (attendancesData as List)
            .map((json) => TeacherAttendanceModel.fromJson(json).toDomain())
            .toList();

        Logger.info(
            'Successfully fetched ${attendances.length} attendance records');
        return right(attendances);
      } else {
        final errorMessage =
            response.data['message'] ?? 'Failed to get attendance history';
        final errorCode =
            response.data['code'] ?? 'fetch_attendance_history_failed';
        Logger.warning('Failed to fetch attendance history: $errorMessage');
        return left(Failure(message: errorMessage, code: errorCode));
      }
    } on DioException catch (e) {
      return _handleDioError(e);
    } catch (e) {
      Logger.error('Error in getAttendanceHistory: $e', error: e);
      debugPrint('Error in getAttendanceHistory: $e');
      return left(Failure(
        message: 'Failed to get attendance history',
        code: 'server_error',
      ));
    }
  }

  @override
  Future<Either<Failure, TeacherAttendanceEntity>> updateAttendanceStatus({
    required String attendanceId,
    required String status,
    String? notes,
  }) async {
    try {
      Logger.info('Updating attendance status: $attendanceId');
      final response = await _apiClient.put(
        ApiConfig.teacherAttendanceById(attendanceId),
        data: {
          'status': status,
          if (notes != null) 'notes': notes,
        },
      );

      if (response.statusCode == 200) {
        final responseData = response.data;
        final attendanceData =
            responseData['attendance'] ?? responseData['data'] ?? responseData;

        final attendance =
            TeacherAttendanceModel.fromJson(attendanceData).toDomain();
        Logger.info('Attendance status updated successfully: $attendanceId');
        return right(attendance);
      } else {
        final errorMessage =
            response.data['message'] ?? 'Failed to update attendance status';
        final errorCode =
            response.data['code'] ?? 'update_attendance_status_failed';
        Logger.warning('Failed to update attendance status: $errorMessage');
        return left(Failure(message: errorMessage, code: errorCode));
      }
    } on DioException catch (e) {
      return _handleDioError(e);
    } catch (e) {
      Logger.error('Error in updateAttendanceStatus: $e', error: e);
      debugPrint('Error in updateAttendanceStatus: $e');
      return left(Failure(
        message: 'Failed to update attendance status',
        code: 'server_error',
      ));
    }
  }

  // Teacher Class Management
  @override
  Future<Either<Failure, List<TeacherClassEntity>>> getTeacherClasses(
      String teacherId) async {
    try {
      Logger.info('Getting classes for teacher: $teacherId');
      final response = await _apiClient.get(
        ApiConfig.teacherClasses,
        queryParameters: {'teacher_id': teacherId},
      );

      if (response.statusCode == 200) {
        final responseData = response.data;
        final classesData =
            responseData['classes'] ?? responseData['data'] ?? [];

        final classes = (classesData as List)
            .map((json) => TeacherClassModel.fromJson(json).toDomain())
            .toList();

        Logger.info('Successfully fetched ${classes.length} classes');
        return right(classes);
      } else {
        final errorMessage =
            response.data['message'] ?? 'Failed to get teacher classes';
        final errorCode =
            response.data['code'] ?? 'fetch_teacher_classes_failed';
        Logger.warning('Failed to fetch teacher classes: $errorMessage');
        return left(Failure(message: errorMessage, code: errorCode));
      }
    } on DioException catch (e) {
      return _handleDioError(e);
    } catch (e) {
      Logger.error('Error in getTeacherClasses: $e', error: e);
      debugPrint('Error in getTeacherClasses: $e');
      return left(Failure(
        message: 'Failed to get teacher classes',
        code: 'server_error',
      ));
    }
  }

  @override
  Future<Either<Failure, List<TeacherClassEntity>>>
      getTeacherClassesByAcademicYear({
    required String teacherId,
    required String academicYear,
  }) async {
    try {
      Logger.info(
          'Getting classes for teacher: $teacherId, academic year: $academicYear');
      final response = await _apiClient.get(
        ApiConfig.teacherClassesByAcademicYear,
        queryParameters: {
          'teacher_id': teacherId,
          'academic_year': academicYear,
        },
      );

      if (response.statusCode == 200) {
        final responseData = response.data;
        final classesData =
            responseData['classes'] ?? responseData['data'] ?? [];

        final classes = (classesData as List)
            .map((json) => TeacherClassModel.fromJson(json).toDomain())
            .toList();

        Logger.info('Successfully fetched ${classes.length} classes');
        return right(classes);
      } else {
        final errorMessage = response.data['message'] ??
            'Failed to get teacher classes by academic year';
        final errorCode =
            response.data['code'] ?? 'fetch_teacher_classes_by_year_failed';
        Logger.warning(
            'Failed to fetch teacher classes by academic year: $errorMessage');
        return left(Failure(message: errorMessage, code: errorCode));
      }
    } on DioException catch (e) {
      return _handleDioError(e);
    } catch (e) {
      Logger.error('Error in getTeacherClassesByAcademicYear: $e', error: e);
      debugPrint('Error in getTeacherClassesByAcademicYear: $e');
      return left(Failure(
        message: 'Failed to get teacher classes by academic year',
        code: 'server_error',
      ));
    }
  }

  @override
  Future<Either<Failure, List<TeacherClassEntity>>>
      getTeacherClassesBySemester({
    required String teacherId,
    required String academicYear,
    required String semester,
  }) async {
    try {
      Logger.info(
          'Getting classes for teacher: $teacherId, semester: $semester');
      final response = await _apiClient.get(
        ApiConfig.teacherClassesBySemester,
        queryParameters: {
          'teacher_id': teacherId,
          'academic_year': academicYear,
          'semester': semester,
        },
      );

      if (response.statusCode == 200) {
        final responseData = response.data;
        final classesData =
            responseData['classes'] ?? responseData['data'] ?? [];

        final classes = (classesData as List)
            .map((json) => TeacherClassModel.fromJson(json).toDomain())
            .toList();

        Logger.info('Successfully fetched ${classes.length} classes');
        return right(classes);
      } else {
        final errorMessage = response.data['message'] ??
            'Failed to get teacher classes by semester';
        final errorCode =
            response.data['code'] ?? 'fetch_teacher_classes_by_semester_failed';
        Logger.warning(
            'Failed to fetch teacher classes by semester: $errorMessage');
        return left(Failure(message: errorMessage, code: errorCode));
      }
    } on DioException catch (e) {
      return _handleDioError(e);
    } catch (e) {
      Logger.error('Error in getTeacherClassesBySemester: $e', error: e);
      debugPrint('Error in getTeacherClassesBySemester: $e');
      return left(Failure(
        message: 'Failed to get teacher classes by semester',
        code: 'server_error',
      ));
    }
  }

  @override
  Future<Either<Failure, TeacherClassEntity>> assignClassToTeacher({
    required String teacherId,
    required String classId,
  }) async {
    try {
      Logger.info('Assigning class $classId to teacher $teacherId');
      final response = await _apiClient.post(
        ApiConfig.teacherClassAssign,
        data: {
          'teacher_id': teacherId,
          'class_id': classId,
        },
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
        final responseData = response.data;
        final classData = responseData['teacher_class'] ??
            responseData['data'] ??
            responseData;

        final teacherClass = TeacherClassModel.fromJson(classData).toDomain();
        Logger.info('Class assigned successfully');
        return right(teacherClass);
      } else {
        final errorMessage =
            response.data['message'] ?? 'Failed to assign class to teacher';
        final errorCode = response.data['code'] ?? 'assign_class_failed';
        Logger.warning('Failed to assign class: $errorMessage');
        return left(Failure(message: errorMessage, code: errorCode));
      }
    } on DioException catch (e) {
      return _handleDioError(e);
    } catch (e) {
      Logger.error('Error in assignClassToTeacher: $e', error: e);
      debugPrint('Error in assignClassToTeacher: $e');
      return left(Failure(
        message: 'Failed to assign class to teacher',
        code: 'server_error',
      ));
    }
  }

  @override
  Future<Either<Failure, Unit>> unassignClassFromTeacher({
    required String teacherId,
    required String classId,
  }) async {
    try {
      Logger.info('Unassigning class $classId from teacher $teacherId');
      final response = await _apiClient.post(
        ApiConfig.teacherClassUnassign,
        data: {
          'teacher_id': teacherId,
          'class_id': classId,
        },
      );

      if (response.statusCode == 200 || response.statusCode == 204) {
        Logger.info('Class unassigned successfully');
        return right(unit);
      } else {
        final errorMessage =
            response.data['message'] ?? 'Failed to unassign class from teacher';
        final errorCode = response.data['code'] ?? 'unassign_class_failed';
        Logger.warning('Failed to unassign class: $errorMessage');
        return left(Failure(message: errorMessage, code: errorCode));
      }
    } on DioException catch (e) {
      return _handleDioError(e);
    } catch (e) {
      Logger.error('Error in unassignClassFromTeacher: $e', error: e);
      debugPrint('Error in unassignClassFromTeacher: $e');
      return left(Failure(
        message: 'Failed to unassign class from teacher',
        code: 'server_error',
      ));
    }
  }

  // Teacher Analytics
  @override
  Future<Either<Failure, TeacherAnalyticsEntity>> getTeacherAnalytics({
    required String teacherId,
    required String period,
    DateTime? startDate,
    DateTime? endDate,
  }) async {
    try {
      Logger.info('Getting analytics for teacher: $teacherId, period: $period');
      final queryParams = <String, dynamic>{
        'teacher_id': teacherId,
        'period': period,
      };
      if (startDate != null) {
        queryParams['start_date'] = startDate.toIso8601String();
      }
      if (endDate != null) {
        queryParams['end_date'] = endDate.toIso8601String();
      }

      final response = await _apiClient.get(
        ApiConfig.teacherAnalytics,
        queryParameters: queryParams,
      );

      if (response.statusCode == 200) {
        final responseData = response.data;
        final analyticsData =
            responseData['analytics'] ?? responseData['data'] ?? responseData;

        final analytics =
            TeacherAnalyticsModel.fromJson(analyticsData).toDomain();
        Logger.info('Successfully fetched teacher analytics');
        return right(analytics);
      } else {
        final errorMessage =
            response.data['message'] ?? 'Failed to get teacher analytics';
        final errorCode = response.data['code'] ?? 'fetch_analytics_failed';
        Logger.warning('Failed to fetch teacher analytics: $errorMessage');
        return left(Failure(message: errorMessage, code: errorCode));
      }
    } on DioException catch (e) {
      return _handleDioError(e);
    } catch (e) {
      Logger.error('Error in getTeacherAnalytics: $e', error: e);
      debugPrint('Error in getTeacherAnalytics: $e');
      return left(Failure(
        message: 'Failed to get teacher analytics',
        code: 'server_error',
      ));
    }
  }

  @override
  Future<Either<Failure, List<TeacherAnalyticsEntity>>>
      getTeacherAnalyticsHistory({
    required String teacherId,
    required String period,
    int? limit,
    int? offset,
  }) async {
    try {
      Logger.info('Getting analytics history for teacher: $teacherId');
      final queryParams = <String, dynamic>{
        'teacher_id': teacherId,
        'period': period,
      };
      if (limit != null) {
        queryParams['limit'] = limit;
      }
      if (offset != null) {
        queryParams['offset'] = offset;
      }

      final response = await _apiClient.get(
        ApiConfig.teacherAnalyticsHistory,
        queryParameters: queryParams,
      );

      if (response.statusCode == 200) {
        final responseData = response.data;
        final analyticsData =
            responseData['analytics'] ?? responseData['data'] ?? [];

        final analytics = (analyticsData as List)
            .map((json) => TeacherAnalyticsModel.fromJson(json).toDomain())
            .toList();

        Logger.info(
            'Successfully fetched ${analytics.length} analytics records');
        return right(analytics);
      } else {
        final errorMessage = response.data['message'] ??
            'Failed to get teacher analytics history';
        final errorCode =
            response.data['code'] ?? 'fetch_analytics_history_failed';
        Logger.warning(
            'Failed to fetch teacher analytics history: $errorMessage');
        return left(Failure(message: errorMessage, code: errorCode));
      }
    } on DioException catch (e) {
      return _handleDioError(e);
    } catch (e) {
      Logger.error('Error in getTeacherAnalyticsHistory: $e', error: e);
      debugPrint('Error in getTeacherAnalyticsHistory: $e');
      return left(Failure(
        message: 'Failed to get teacher analytics history',
        code: 'server_error',
      ));
    }
  }

  @override
  Future<Either<Failure, Map<String, dynamic>>> getTeacherDashboard(
      String teacherId) async {
    try {
      Logger.info('Getting dashboard for teacher: $teacherId');
      final response = await _apiClient.get(
        ApiConfig.teacherDashboard,
        queryParameters: {'teacher_id': teacherId},
      );

      if (response.statusCode == 200) {
        final responseData = response.data;
        final dashboardData =
            responseData['dashboard'] ?? responseData['data'] ?? responseData;

        Logger.info('Successfully fetched teacher dashboard');
        return right(Map<String, dynamic>.from(dashboardData));
      } else {
        final errorMessage =
            response.data['message'] ?? 'Failed to get teacher dashboard';
        final errorCode = response.data['code'] ?? 'fetch_dashboard_failed';
        Logger.warning('Failed to fetch teacher dashboard: $errorMessage');
        return left(Failure(message: errorMessage, code: errorCode));
      }
    } on DioException catch (e) {
      return _handleDioError(e);
    } catch (e) {
      Logger.error('Error in getTeacherDashboard: $e', error: e);
      debugPrint('Error in getTeacherDashboard: $e');
      return left(Failure(
        message: 'Failed to get teacher dashboard',
        code: 'server_error',
      ));
    }
  }

  @override
  Future<Either<Failure, List<Map<String, dynamic>>>>
      getTeacherPerformanceReport({
    required String teacherId,
    DateTime? startDate,
    DateTime? endDate,
  }) async {
    try {
      Logger.info('Getting performance report for teacher: $teacherId');
      final queryParams = <String, dynamic>{
        'teacher_id': teacherId,
      };
      if (startDate != null) {
        queryParams['start_date'] = startDate.toIso8601String();
      }
      if (endDate != null) {
        queryParams['end_date'] = endDate.toIso8601String();
      }

      final response = await _apiClient.get(
        ApiConfig.teacherPerformanceReport,
        queryParameters: queryParams,
      );

      if (response.statusCode == 200) {
        final responseData = response.data;
        final reportsData =
            responseData['reports'] ?? responseData['data'] ?? [];

        final reports = (reportsData as List)
            .map((json) => Map<String, dynamic>.from(json))
            .toList();

        Logger.info(
            'Successfully fetched ${reports.length} performance reports');
        return right(reports);
      } else {
        final errorMessage = response.data['message'] ??
            'Failed to get teacher performance report';
        final errorCode =
            response.data['code'] ?? 'fetch_performance_report_failed';
        Logger.warning('Failed to fetch performance report: $errorMessage');
        return left(Failure(message: errorMessage, code: errorCode));
      }
    } on DioException catch (e) {
      return _handleDioError(e);
    } catch (e) {
      Logger.error('Error in getTeacherPerformanceReport: $e', error: e);
      debugPrint('Error in getTeacherPerformanceReport: $e');
      return left(Failure(
        message: 'Failed to get teacher performance report',
        code: 'server_error',
      ));
    }
  }

  /// Handle DioException and convert to Failure
  Either<Failure, T> _handleDioError<T>(DioException error) {
    Logger.error('DioException: ${error.message}', error: error);

    if (error.response != null) {
      // Server responded with error status
      final statusCode = error.response!.statusCode;
      final responseData = error.response!.data;

      final errorMessage = responseData['message'] ??
          responseData['error'] ??
          _getDefaultErrorMessage(statusCode);
      final errorCode =
          responseData['code'] ?? _getDefaultErrorCode(statusCode);

      switch (statusCode) {
        case 400:
          return left(Failure(
            message: errorMessage,
            code: errorCode,
            details: responseData['details'],
          ));
        case 401:
          return left(Failure(
            message: errorMessage,
            code: 'unauthorized',
            details: 'Invalid credentials or token expired',
          ));
        case 403:
          return left(Failure(
            message: errorMessage,
            code: 'forbidden',
            details: 'Access denied',
          ));
        case 404:
          return left(Failure(
            message: errorMessage,
            code: 'not_found',
            details: 'Resource not found',
          ));
        case 409:
          return left(Failure(
            message: errorMessage,
            code: 'conflict',
            details: responseData['details'],
          ));
        case 422:
          return left(Failure(
            message: errorMessage,
            code: 'validation_error',
            details: responseData['details'],
            metadata: responseData['errors'],
          ));
        case 500:
        case 502:
        case 503:
          return left(Failure(
            message: errorMessage,
            code: 'server_error',
            details: 'Server error occurred',
          ));
        default:
          return left(Failure(
            message: errorMessage,
            code: errorCode,
            details: 'HTTP $statusCode',
          ));
      }
    } else if (error.type == DioExceptionType.connectionTimeout ||
        error.type == DioExceptionType.receiveTimeout ||
        error.type == DioExceptionType.sendTimeout) {
      return left(Failure(
        message: 'Connection timeout. Please check your internet connection.',
        code: 'timeout',
      ));
    } else if (error.type == DioExceptionType.connectionError) {
      return left(Failure(
        message: 'No internet connection. Please check your network.',
        code: 'network_error',
      ));
    } else {
      return left(Failure(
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
