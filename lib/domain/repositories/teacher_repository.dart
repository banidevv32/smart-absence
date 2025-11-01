import 'package:dartz/dartz.dart';
import '../entities/teacher_attendance_entity.dart';
import '../entities/teacher_class_entity.dart';
import '../entities/teacher_analytics_entity.dart';
import '../failures/failure.dart';
import '../entities/user_entity.dart';

abstract class ITeacherRepository {
  // Teacher Profile Management
  Future<Either<Failure, UserEntity>> getTeacherById(String teacherId);
  Future<Either<Failure, UserEntity>> getTeacherByUserId(String userId);
  Future<Either<Failure, List<UserEntity>>> getAllTeachers();
  Future<Either<Failure, List<UserEntity>>> getTeachersByDepartment(
      String department);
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
  });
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
  });
  Future<Either<Failure, Unit>> deleteTeacher(String teacherId);

  // Teacher Attendance Management
  Future<Either<Failure, TeacherAttendanceEntity>> checkIn({
    required String teacherId,
    required DateTime checkInTime,
    double? latitude,
    double? longitude,
    String? locationName,
    String? notes,
    String? faceId,
    Map<String, dynamic>? deviceInfo,
  });
  Future<Either<Failure, TeacherAttendanceEntity>> checkOut({
    required String attendanceId,
    required DateTime checkOutTime,
    String? notes,
  });
  Future<Either<Failure, TeacherAttendanceEntity>> getTodayAttendance(
      String teacherId);
  Future<Either<Failure, List<TeacherAttendanceEntity>>> getAttendanceHistory({
    required String teacherId,
    DateTime? startDate,
    DateTime? endDate,
    String? status,
    int? limit,
    int? offset,
  });
  Future<Either<Failure, TeacherAttendanceEntity>> updateAttendanceStatus({
    required String attendanceId,
    required String status,
    String? notes,
  });

  // Teacher Class Management
  Future<Either<Failure, List<TeacherClassEntity>>> getTeacherClasses(
      String teacherId);
  Future<Either<Failure, List<TeacherClassEntity>>>
      getTeacherClassesByAcademicYear({
    required String teacherId,
    required String academicYear,
  });
  Future<Either<Failure, List<TeacherClassEntity>>>
      getTeacherClassesBySemester({
    required String teacherId,
    required String academicYear,
    required String semester,
  });
  Future<Either<Failure, TeacherClassEntity>> assignClassToTeacher({
    required String teacherId,
    required String classId,
  });
  Future<Either<Failure, Unit>> unassignClassFromTeacher({
    required String teacherId,
    required String classId,
  });

  // Teacher Analytics
  Future<Either<Failure, TeacherAnalyticsEntity>> getTeacherAnalytics({
    required String teacherId,
    required String period,
    DateTime? startDate,
    DateTime? endDate,
  });
  Future<Either<Failure, List<TeacherAnalyticsEntity>>>
      getTeacherAnalyticsHistory({
    required String teacherId,
    required String period,
    int? limit,
    int? offset,
  });
  Future<Either<Failure, Map<String, dynamic>>> getTeacherDashboard(
      String teacherId);
  Future<Either<Failure, List<Map<String, dynamic>>>>
      getTeacherPerformanceReport({
    required String teacherId,
    DateTime? startDate,
    DateTime? endDate,
  });
}
