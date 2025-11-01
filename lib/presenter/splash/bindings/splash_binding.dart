import 'package:get/get.dart';
import '../../../core/controllers/session_controller.dart';

class SplashBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<SessionController>(() => SessionController(), fenix: true);
  }
}
