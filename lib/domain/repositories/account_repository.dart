import 'package:dartz/dartz.dart';
import '../entities/account_entity.dart';
import '../failures/failure.dart';

abstract class IAccountRepository {
  Future<Either<Failure, List<AccountEntity>>> getAllAccounts();

  Future<Either<Failure, List<AccountEntity>>> getAccountsByType(
      AccountType type);

  Future<Either<Failure, List<AccountEntity>>> searchAccounts(String query);

  Future<Either<Failure, AccountEntity>> getAccountById(String id);

  Future<Either<Failure, AccountEntity>> createAccount(AccountEntity account);

  Future<Either<Failure, AccountEntity>> updateAccount(AccountEntity account);

  Future<Either<Failure, Unit>> deleteAccount(String id);

  Future<Either<Failure, Map<String, int>>> getAccountStats();
}
