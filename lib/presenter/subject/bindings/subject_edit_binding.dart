import 'package:get/get.dart';
import '../controllers/subject_edit_controller.dart';

class SubjectEditBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<SubjectEditController>(
      () => SubjectEditController(),
    );
  }
}
