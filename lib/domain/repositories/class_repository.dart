import 'package:dartz/dartz.dart';
import '../entities/class_entity.dart';
import '../failures/failure.dart';

abstract class IClassRepository {
  Future<Either<Failure, List<ClassEntity>>> getAllClasses();

  Future<Either<Failure, List<ClassEntity>>> getClassesByAcademicYear(
      String academicYear);

  Future<Either<Failure, List<ClassEntity>>> getClassesBySemester(
      String semester);

  Future<Either<Failure, ClassEntity>> getClassById(String classId);

  Future<Either<Failure, ClassEntity>> createClass({
    required String name,
    required String code,
    required String description,
    required String academicYear,
    required String semester,
    required int maxStudents,
  });

  Future<Either<Failure, ClassEntity>> updateClass({
    required String classId,
    String? name,
    String? code,
    String? description,
    String? academicYear,
    String? semester,
    int? maxStudents,
    bool? isActive,
  });

  Future<Either<Failure, Unit>> deleteClass(String classId);
}
