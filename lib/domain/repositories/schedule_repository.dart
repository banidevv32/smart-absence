import 'package:dartz/dartz.dart';
import '../entities/schedule_entity.dart';
import '../failures/failure.dart';

abstract class IScheduleRepository {
  Future<Either<Failure, List<ScheduleEntity>>> getAllSchedules();

  Future<Either<Failure, List<ScheduleEntity>>> getSchedulesBySubject(
      String subjectId);

  Future<Either<Failure, List<ScheduleEntity>>> getSchedulesByTeacher(
      String teacherId);

  Future<Either<Failure, List<ScheduleEntity>>> getSchedulesByClass(
      String classId);

  Future<Either<Failure, List<ScheduleEntity>>> getTodaySchedules();

  Future<Either<Failure, List<ScheduleEntity>>> getSchedulesByDay(
      String dayOfWeek);

  Future<Either<Failure, ScheduleEntity>> getScheduleById(String scheduleId);

  Future<Either<Failure, ScheduleEntity>> createSchedule({
    required String subjectId,
    required String teacherId,
    required String classId,
    required String dayOfWeek,
    required String startTime,
    required String endTime,
    required String room,
    required String type,
  });

  Future<Either<Failure, ScheduleEntity>> updateSchedule({
    required String scheduleId,
    String? subjectId,
    String? teacherId,
    String? classId,
    String? dayOfWeek,
    String? startTime,
    String? endTime,
    String? room,
    String? type,
    bool? isActive,
  });

  Future<Either<Failure, Unit>> deleteSchedule(String scheduleId);
}
