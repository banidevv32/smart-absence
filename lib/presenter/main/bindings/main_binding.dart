import 'package:get/get.dart';
import '../controllers/main_controller.dart';

class MainBinding extends Bindings {
  @override
  void dependencies() {
    // Register main controller
    Get.lazyPut<MainController>(
      () => MainController(
        Get.find(),
        Get.find(),
      ),
    );
  }
}
