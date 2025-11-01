import 'package:get/get.dart';
import '../../../../domain/entities/account_entity.dart';
import '../../../../domain/repositories/account_repository.dart';
import '../../../../core/utils/logger.dart';

class AccountController extends GetxController {
  final IAccountRepository _accountRepository;

  final RxList<AccountEntity> accounts = RxList<AccountEntity>([]);
  final RxList<AccountEntity> filteredAccounts = RxList<AccountEntity>([]);
  final RxString searchQuery = ''.obs;
  final RxString selectedFilter = 'Semua'.obs;

  final RxInt totalTeachers = 0.obs;
  final RxInt totalStudents = 0.obs;
  final RxBool isLoading = false.obs;
  final RxString errorMessage = ''.obs;

  AccountController(this._accountRepository);

  @override
  void onInit() {
    super.onInit();
    loadAccounts();
  }

  void loadAccounts() async {
    try {
      isLoading.value = true;
      errorMessage.value = '';

      final result = await _accountRepository.getAllAccounts();

      result.fold(
        (failure) {
          Logger.error('Failed to load accounts: ${failure.message}');
          errorMessage.value = failure.message;
        },
        (accountsList) {
          accounts.value = accountsList;
          updateStats();
          filterAccounts();
          Logger.info('Successfully loaded ${accountsList.length} accounts');
        },
      );
    } catch (e) {
      Logger.error('Unexpected error in loadAccounts: $e');
      errorMessage.value = 'Terjadi kesalahan saat memuat data';
    } finally {
      isLoading.value = false;
    }
  }

  void updateStats() {
    totalTeachers.value =
        accounts.where((a) => a.type == AccountType.teacher).length;
    totalStudents.value =
        accounts.where((a) => a.type == AccountType.student).length;
  }

  void filterAccounts() {
    var filtered = accounts.toList();

    // Apply type filter
    if (selectedFilter.value != 'Semua') {
      final type = selectedFilter.value == 'Guru'
          ? AccountType.teacher
          : AccountType.student;
      filtered = filtered.where((a) => a.type == type).toList();
    }

    // Apply search filter
    if (searchQuery.value.isNotEmpty) {
      filtered = filtered
          .where((a) =>
              a.name.toLowerCase().contains(searchQuery.value.toLowerCase()) ||
              a.id.toLowerCase().contains(searchQuery.value.toLowerCase()))
          .toList();
    }

    filteredAccounts.value = filtered;
  }

  void setFilter(String filter) {
    selectedFilter.value = filter;
    filterAccounts();
  }

  void setSearchQuery(String query) {
    searchQuery.value = query;
    filterAccounts();
  }

  void refreshAccounts() {
    loadAccounts();
  }

  void onAddAccount() {
    // TODO: Implement add account functionality
    Get.toNamed('/account/add');
  }

  void onAccountTap(AccountEntity account) {
    // TODO: Implement account details view
    Get.toNamed('/account/details', arguments: account);
  }

  Future<void> deleteAccount(String accountId) async {
    try {
      isLoading.value = true;
      errorMessage.value = '';

      final result = await _accountRepository.deleteAccount(accountId);

      result.fold(
        (failure) {
          Logger.error('Failed to delete account: ${failure.message}');
          errorMessage.value = failure.message;
        },
        (_) {
          Logger.info('Successfully deleted account with ID: $accountId');
          // Remove from local list
          accounts.removeWhere((account) => account.id == accountId);
          updateStats();
          filterAccounts();
        },
      );
    } catch (e) {
      Logger.error('Unexpected error in deleteAccount: $e');
      errorMessage.value = 'Terjadi kesalahan saat menghapus akun';
    } finally {
      isLoading.value = false;
    }
  }
}
