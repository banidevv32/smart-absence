import 'package:get/get.dart';
import '../models/augmentation_history_model.dart';

class AugmentationHistoryController extends GetxController {
  final RxList<AugmentationHistoryModel> historyItems = <AugmentationHistoryModel>[].obs;
  final Rx<AugmentationSummaryModel> summary = AugmentationSummaryModel(
    totalStudents: 0,
    successfulAugmentations: 0,
    needsReview: 0,
  ).obs;
  
  final RxString selectedClass = 'Semua'.obs;
  final RxBool isLoading = false.obs;
  final RxInt page = 1.obs;
  final RxBool hasMoreData = true.obs;

  @override
  void onInit() {
    super.onInit();
    fetchInitialData();
  }

  void fetchInitialData() async {
    isLoading.value = true;
    try {
      // TODO: Replace with actual API call
      await Future.delayed(Duration(seconds: 1)); // Simulate API call
      
      // Dummy data for testing
      summary.value = AugmentationSummaryModel(
        totalStudents: 1245,
        successfulAugmentations: 1180,
        needsReview: 65,
      );

      historyItems.value = [
        AugmentationHistoryModel(
          studentName: 'Siti Nurhaliza',
          studentId: '2024001',
          avatarUrl: 'https://storage.googleapis.com/uxpilot-auth.appspot.com/avatars/avatar-1.jpg',
          status: 'Berhasil',
          originalPhotos: 15,
          augmentedPhotos: 45,
          accuracy: 98,
          timestamp: DateTime.parse('2025-01-15 14:30:00'),
          duration: '2m 15s',
          className: 'Kelas 12A - IPA',
        ),
        // Add more dummy data as needed
      ];
    } catch (e) {
      print('Error fetching data: $e');
    } finally {
      isLoading.value = false;
    }
  }

  void loadMore() async {
    if (isLoading.value || !hasMoreData.value) return;
    
    isLoading.value = true;
    try {
      await Future.delayed(Duration(seconds: 1)); // Simulate API call
      page.value++;
      
      // TODO: Replace with actual API call
      // For now, just simulate no more data after page 3
      if (page.value > 3) {
        hasMoreData.value = false;
        return;
      }

      // Add more dummy data
      historyItems.addAll([
        // Add more items here
      ]);
    } catch (e) {
      print('Error loading more data: $e');
    } finally {
      isLoading.value = false;
    }
  }

  void filterByClass(String className) {
    selectedClass.value = className;
    page.value = 1;
    hasMoreData.value = true;
    fetchInitialData();
  }

  void applyFilter() {
    // TODO: Implement filter logic
    Get.back(); // Close filter dialog
    fetchInitialData();
  }
}
