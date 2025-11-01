import 'package:get/get.dart';
import '../../../core/di/dependency_injection.dart';
import '../../../domain/repositories/subject_analytics_repository.dart';
import '../controllers/subject_analytics_controller.dart';

class SubjectAnalyticsBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<ISubjectAnalyticsRepository>(
      () => DependencyInjection.getSubjectAnalyticsRepository(),
    );
    Get.lazyPut<SubjectAnalyticsController>(
      () => SubjectAnalyticsController(Get.find<ISubjectAnalyticsRepository>()),
    );
  }
}
