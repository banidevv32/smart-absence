import 'package:get/get.dart';
import '../../../../domain/repositories/augmentation_repository.dart';
import '../controllers/augmentation_history_controller.dart';

class AugmentationHistoryBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<AugmentationHistoryController>(
      () => AugmentationHistoryController(Get.find<IAugmentationRepository>()),
    );
  }
}
