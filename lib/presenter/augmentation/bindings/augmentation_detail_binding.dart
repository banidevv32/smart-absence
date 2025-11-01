import 'package:get/get.dart';
import '../controllers/augmentation_detail_controller.dart';

class AugmentationDetailBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<AugmentationDetailController>(() => AugmentationDetailController());
  }
}