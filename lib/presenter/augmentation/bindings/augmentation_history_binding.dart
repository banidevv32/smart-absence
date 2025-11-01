import 'package:get/get.dart';
import '../controllers/augmentation_history_controller.dart';

class AugmentationHistoryBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<AugmentationHistoryController>(
      () => AugmentationHistoryController(),
    );
  }
}
