import 'package:get/get.dart';
import 'package:smart_absence/core/config/mongodb_config.dart';
import '../../../../data/repositories/account_repository_impl.dart';
import '../../../../domain/repositories/account_repository.dart';
import '../controllers/account_controller.dart';

class AccountBinding extends Bindings {
  @override
  void dependencies() {

    // Register controller with repository dependency
    Get.lazyPut<AccountController>(
      () => AccountController(Get.find<IAccountRepository>()),
    );
  }
}
