import 'package:dartz/dartz.dart';
import '../entities/user_entity.dart';
import '../failures/failure.dart';

abstract class IAuthRepository {
  Future<Either<Failure, UserEntity>> signInWithEmailAndPassword({
    required String email,
    required String password,
  });

  Future<Either<Failure, UserEntity>> signInWithFaceRecognition({
    required String faceId,
  });

  Future<Either<Failure, UserEntity>> registerWithEmailAndPassword({
    required String email,
    required String password,
    required String name,
    required String phone,
    String? photoPath,
  });

  Future<Either<Failure, UserEntity>> registerWithGoogle();

  Future<Either<Failure, Unit>> signOut();
  
  Future<Option<UserEntity>> getSignedInUser();
}
