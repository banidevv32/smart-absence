import 'package:get/get.dart';
import 'package:smart_absence/domain/repositories/auth_repository.dart';
import 'package:smart_absence/domain/repositories/main_dashboard_repository.dart';
import '../controllers/main_controller.dart';

class MainBinding extends Bindings {
  @override
  void dependencies() {
    // Register main controller
    Get.lazyPut<MainController>(
      () => MainController(
        Get.find<IAuthRepository>(),
        Get.find<IMainDashboardRepository>(),
      ),
    );
  }
}
