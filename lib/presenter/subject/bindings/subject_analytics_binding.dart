import 'package:get/get.dart';
import '../controllers/subject_analytics_controller.dart';

class SubjectAnalyticsBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<SubjectAnalyticsController>(
      () => SubjectAnalyticsController(Get.find()),
    );
  }
}
