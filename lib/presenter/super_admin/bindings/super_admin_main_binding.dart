import 'package:get/get.dart';
import '../../../core/network/api_client.dart';
import '../controllers/super_admin_main_controller.dart';
import '../../../data/repositories/super_admin_repository_impl.dart';
import '../../../domain/repositories/super_admin_repository.dart';

class SuperAdminMainBinding extends Bindings {
  @override
  void dependencies() {
    // Data Source

    // Repository
    Get.lazyPut<ISuperAdminRepository>(
      () => SuperAdminRepositoryImpl(
        ApiClient.instance,
      ),
    );

    // Controller
    Get.lazyPut<SuperAdminMainController>(
      () => SuperAdminMainController(
        superAdminRepository: Get.find<ISuperAdminRepository>(),
      ),
    );
  }
}
