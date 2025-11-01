import 'package:get/get.dart';

class AugmentationDetailController extends GetxController {
  // Student Info
  final RxString studentName = 'Siti Nurhaliza'.obs;
  final RxString studentNIS = '2024001'.obs;
  final RxString studentClass = '12A - IPA'.obs;
  final RxString studentImage = 'https://storage.googleapis.com/uxpilot-auth.appspot.com/avatars/avatar-1.jpg'.obs;
  final RxString status = 'Berhasil'.obs;

  // Statistics
  final RxInt originalPhotoCount = 15.obs;
  final RxInt augmentedPhotoCount = 45.obs;
  final RxDouble accuracy = 98.0.obs;
  final RxString processDuration = '2m 15s'.obs;
  final RxString processedDate = '15 Januari 2025, 14:30'.obs;

  // Process Details
  final RxList<String> augmentationMethods = ['Rotation', 'Flip', 'Brightness'].obs;
  final RxString resolution = '224x224 px'.obs;
  final RxString outputFormat = 'JPEG'.obs;
  final RxString quality = 'Excellent'.obs;

  // Photos
  final RxList<String> originalPhotos = <String>[].obs;
  final RxList<Map<String, String>> augmentedPhotos = <Map<String, String>>[].obs;

  @override
  void onInit() {
    super.onInit();
    _loadPhotos();
  }

  void _loadPhotos() {
    // Load original photos
    originalPhotos.value = [
      'https://storage.googleapis.com/uxpilot-auth.appspot.com/e7fa8b8496-d1e8180c060e0560528a.png',
      'https://storage.googleapis.com/uxpilot-auth.appspot.com/6e5594f98b-27baab7b897098aa6276.png',
      'https://storage.googleapis.com/uxpilot-auth.appspot.com/5f24b05706-47a2c992b63f5b4e3b8c.png',
      'https://storage.googleapis.com/uxpilot-auth.appspot.com/78858dfc4b-14d9f118d79a66106b79.png',
      'https://storage.googleapis.com/uxpilot-auth.appspot.com/78c09bc5e4-d93df10f3d3f012a9a91.png',
    ];

    // Load augmented photos with their descriptions
    augmentedPhotos.value = [
      {'url': 'https://storage.googleapis.com/uxpilot-auth.appspot.com/58b85f1415-5a38dd6d0f8b7e6e2223.png', 'description': 'Rotasi 15°'},
      {'url': 'https://storage.googleapis.com/uxpilot-auth.appspot.com/66258a1309-6136cb55eb94ba0ce0b0.png', 'description': 'Flip Horizontal'},
      {'url': 'https://storage.googleapis.com/uxpilot-auth.appspot.com/53f496e4c1-4e4097d66b39dd984bff.png', 'description': 'Brightness +20%'},
      {'url': 'https://storage.googleapis.com/uxpilot-auth.appspot.com/58b85f1415-056dd562f31a59678fe5.png', 'description': 'Rotasi -10°'},
      {'url': 'https://storage.googleapis.com/uxpilot-auth.appspot.com/b07a1e17cb-0fd910de877af4f59a29.png', 'description': 'Kontras +15%'},
      {'url': 'https://storage.googleapis.com/uxpilot-auth.appspot.com/482a2dde09-4499ed7eafeaf3f9ecea.png', 'description': 'Zoom 1.2x'},
    ];
  }

  void downloadAllPhotos() {
    // TODO: Implement download functionality
  }

  void shareResults() {
    // TODO: Implement share functionality
  }

  void viewAllAugmentedPhotos() {
    // TODO: Implement navigation to all augmented photos view
  }
}