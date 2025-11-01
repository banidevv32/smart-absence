import 'package:dartz/dartz.dart';
import '../entities/subject_entity.dart';
import '../failures/failure.dart';

abstract class ISubjectRepository {
  Future<Either<Failure, List<SubjectEntity>>> getAllSubjects();

  Future<Either<Failure, List<SubjectEntity>>> getSubjectsByTeacher(
      String teacherId);

  Future<Either<Failure, List<SubjectEntity>>> getSubjectsByClass(
      String classId);

  Future<Either<Failure, SubjectEntity>> getSubjectById(String subjectId);

  Future<Either<Failure, SubjectEntity>> createSubject({
    required String name,
    required String code,
    required String description,
    required String teacherId,
    required String classId,
    required int credits,
    required String semester,
    required String academicYear,
  });

  Future<Either<Failure, SubjectEntity>> updateSubject({
    required String subjectId,
    String? name,
    String? code,
    String? description,
    String? teacherId,
    String? classId,
    int? credits,
    String? semester,
    String? academicYear,
    bool? isActive,
  });

  Future<Either<Failure, Unit>> deleteSubject(String subjectId);
}
