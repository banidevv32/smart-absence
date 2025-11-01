import 'package:get/get.dart';
import '../controllers/teacher_main_controller.dart';

class TeacherMainBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<TeacherMainController>(() => TeacherMainController());
  }
}
