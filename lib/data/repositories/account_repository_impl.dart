import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import '../../core/config/api_config.dart';
import '../../core/network/api_client.dart';
import '../../core/utils/logger.dart';
import '../../domain/entities/account_entity.dart';
import '../../domain/failures/failure.dart';
import '../../domain/repositories/account_repository.dart';
import '../models/account_model.dart';

class AccountRepository implements IAccountRepository {
  final ApiClient _apiClient;

  AccountRepository(this._apiClient);

  @override
  Future<Either<Failure, List<AccountEntity>>> getAllAccounts() async {
    try {
      Logger.info('Fetching all accounts');
      final response = await _apiClient.get(
        ApiConfig.accounts,
      );

      if (response.statusCode == 200) {
        final responseData = response.data;
        final accountsData =
            responseData['accounts'] ?? responseData['data'] ?? [];

        final accounts = (accountsData as List)
            .map((json) => AccountModel.fromJson(json).toDomain())
            .toList();

        Logger.info('Successfully fetched ${accounts.length} accounts');
        return right(accounts);
      } else {
        final errorMessage =
            response.data['message'] ?? 'Failed to fetch accounts';
        final errorCode = response.data['code'] ?? 'fetch_accounts_failed';
        Logger.warning('Failed to fetch accounts: $errorMessage');
        return left(Failure(message: errorMessage, code: errorCode));
      }
    } on DioException catch (e) {
      return _handleDioError(e);
    } catch (e) {
      Logger.error('Error in getAllAccounts: $e', error: e);
      debugPrint('Error in getAllAccounts: $e');
      return left(Failure(message: 'Server error', code: 'server_error'));
    }
  }

  @override
  Future<Either<Failure, List<AccountEntity>>> getAccountsByType(
      AccountType type) async {
    try {
      Logger.info('Fetching accounts by type: ${type.toString()}');
      final typeStr = type.toString().split('.').last;

      final response = await _apiClient.get(
        ApiConfig.accounts,
        queryParameters: {'type': typeStr},
      );

      if (response.statusCode == 200) {
        final responseData = response.data;
        final accountsData =
            responseData['accounts'] ?? responseData['data'] ?? [];

        final accounts = (accountsData as List)
            .map((json) => AccountModel.fromJson(json).toDomain())
            .toList();

        Logger.info(
            'Successfully fetched ${accounts.length} accounts of type ${type.toString()}');
        return right(accounts);
      } else {
        final errorMessage =
            response.data['message'] ?? 'Failed to fetch accounts by type';
        final errorCode =
            response.data['code'] ?? 'fetch_accounts_by_type_failed';
        Logger.warning('Failed to fetch accounts by type: $errorMessage');
        return left(Failure(message: errorMessage, code: errorCode));
      }
    } on DioException catch (e) {
      return _handleDioError(e);
    } catch (e) {
      Logger.error('Unexpected error in getAccountsByType: $e', error: e);
      debugPrint('Error in getAccountsByType: $e');
      return left(Failure(message: 'Server error', code: 'server_error'));
    }
  }

  @override
  Future<Either<Failure, List<AccountEntity>>> searchAccounts(
      String query) async {
    try {
      Logger.info('Searching accounts with query: $query');

      final response = await _apiClient.get(
        ApiConfig.accounts,
        queryParameters: {'search': query},
      );

      if (response.statusCode == 200) {
        final responseData = response.data;
        final accountsData =
            responseData['accounts'] ?? responseData['data'] ?? [];

        final accounts = (accountsData as List)
            .map((json) => AccountModel.fromJson(json).toDomain())
            .toList();

        Logger.info('Search returned ${accounts.length} accounts');
        return right(accounts);
      } else {
        final errorMessage =
            response.data['message'] ?? 'Failed to search accounts';
        final errorCode = response.data['code'] ?? 'search_accounts_failed';
        Logger.warning('Failed to search accounts: $errorMessage');
        return left(Failure(message: errorMessage, code: errorCode));
      }
    } on DioException catch (e) {
      return _handleDioError(e);
    } catch (e) {
      Logger.error('Unexpected error in searchAccounts: $e', error: e);
      debugPrint('Error in searchAccounts: $e');
      return left(Failure(message: 'Server error', code: 'server_error'));
    }
  }

  @override
  Future<Either<Failure, AccountEntity>> getAccountById(String id) async {
    try {
      Logger.info('Fetching account by ID: $id');

      final response = await _apiClient.get(
        ApiConfig.accountById(id),
      );

      if (response.statusCode == 200) {
        final responseData = response.data;
        final accountData =
            responseData['account'] ?? responseData['data'] ?? responseData;

        final account = AccountModel.fromJson(accountData).toDomain();
        Logger.info('Successfully fetched account: ${account.name}');
        return right(account);
      } else {
        final errorMessage = response.data['message'] ?? 'Account not found';
        final errorCode = response.data['code'] ?? 'account_not_found';
        Logger.warning('Account not found: $id');
        return left(Failure(message: errorMessage, code: errorCode));
      }
    } on DioException catch (e) {
      return _handleDioError(e);
    } catch (e) {
      Logger.error('Unexpected error in getAccountById: $e', error: e);
      debugPrint('Error in getAccountById: $e');
      return left(Failure(message: 'Server error', code: 'server_error'));
    }
  }

  @override
  Future<Either<Failure, AccountEntity>> createAccount(
      AccountEntity account) async {
    try {
      Logger.info('Creating new account: ${account.name}');
      final accountModel = AccountModel.fromDomain(account);
      final accountData = accountModel.toJson();

      final response = await _apiClient.post(
        ApiConfig.accounts,
        data: accountData,
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
        final responseData = response.data;
        final createdAccountData =
            responseData['account'] ?? responseData['data'] ?? responseData;

        final createdAccount =
            AccountModel.fromJson(createdAccountData).toDomain();
        Logger.info('Successfully created account: ${createdAccount.name}');
        return right(createdAccount);
      } else {
        final errorMessage =
            response.data['message'] ?? 'Failed to create account';
        final errorCode = response.data['code'] ?? 'create_account_failed';
        Logger.warning('Failed to create account: $errorMessage');
        return left(Failure(message: errorMessage, code: errorCode));
      }
    } on DioException catch (e) {
      return _handleDioError(e);
    } catch (e) {
      Logger.error('Unexpected error in createAccount: $e', error: e);
      debugPrint('Error in createAccount: $e');
      return left(Failure(message: 'Server error', code: 'server_error'));
    }
  }

  @override
  Future<Either<Failure, AccountEntity>> updateAccount(
      AccountEntity account) async {
    try {
      Logger.info('Updating account: ${account.name}');
      final accountModel = AccountModel.fromDomain(account);
      final accountData = accountModel.toJson();

      final response = await _apiClient.put(
        ApiConfig.accountById(account.id),
        data: accountData,
      );

      if (response.statusCode == 200) {
        final responseData = response.data;
        final updatedAccountData =
            responseData['account'] ?? responseData['data'] ?? responseData;

        final updatedAccount =
            AccountModel.fromJson(updatedAccountData).toDomain();
        Logger.info('Successfully updated account: ${updatedAccount.name}');
        return right(updatedAccount);
      } else {
        final errorMessage =
            response.data['message'] ?? 'Failed to update account';
        final errorCode = response.data['code'] ?? 'update_account_failed';
        Logger.warning('Failed to update account: $errorMessage');
        return left(Failure(message: errorMessage, code: errorCode));
      }
    } on DioException catch (e) {
      return _handleDioError(e);
    } catch (e) {
      Logger.error('Unexpected error in updateAccount: $e', error: e);
      debugPrint('Error in updateAccount: $e');
      return left(Failure(message: 'Server error', code: 'server_error'));
    }
  }

  @override
  Future<Either<Failure, Unit>> deleteAccount(String id) async {
    try {
      Logger.info('Deleting account with ID: $id');

      final response = await _apiClient.delete(
        ApiConfig.accountById(id),
      );

      if (response.statusCode == 200 || response.statusCode == 204) {
        Logger.info('Successfully deleted account with ID: $id');
        return right(unit);
      } else {
        final errorMessage =
            response.data['message'] ?? 'Failed to delete account';
        final errorCode = response.data['code'] ?? 'delete_account_failed';
        Logger.warning('Failed to delete account: $errorMessage');
        return left(Failure(message: errorMessage, code: errorCode));
      }
    } on DioException catch (e) {
      return _handleDioError(e);
    } catch (e) {
      Logger.error('Unexpected error in deleteAccount: $e', error: e);
      debugPrint('Error in deleteAccount: $e');
      return left(Failure(message: 'Server error', code: 'server_error'));
    }
  }

  @override
  Future<Either<Failure, Map<String, int>>> getAccountStats() async {
    try {
      Logger.info('Fetching account statistics');

      final response = await _apiClient.get(
        ApiConfig.accountsStats,
      );

      if (response.statusCode == 200) {
        final responseData = response.data;
        final statsData =
            responseData['stats'] ?? responseData['data'] ?? responseData;

        final stats = Map<String, int>.from(statsData);
        Logger.info('Successfully fetched account statistics: $stats');
        return right(stats);
      } else {
        final errorMessage =
            response.data['message'] ?? 'Failed to fetch account statistics';
        final errorCode = response.data['code'] ?? 'fetch_stats_failed';
        Logger.warning('Failed to fetch account statistics: $errorMessage');
        return left(Failure(message: errorMessage, code: errorCode));
      }
    } on DioException catch (e) {
      return _handleDioError(e);
    } catch (e) {
      Logger.error('Unexpected error in getAccountStats: $e', error: e);
      debugPrint('Error in getAccountStats: $e');
      return left(Failure(message: 'Server error', code: 'server_error'));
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
