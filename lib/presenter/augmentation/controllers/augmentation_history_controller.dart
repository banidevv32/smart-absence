import 'package:get/get.dart';
import '../../../../core/controllers/session_controller.dart';
import '../../../../domain/repositories/augmentation_repository.dart';
import '../../../../domain/entities/augmentation_session_entity.dart';
import '../models/augmentation_history_model.dart';

class AugmentationHistoryController extends GetxController {
  final IAugmentationRepository _repository;
  final SessionController _sessionController = Get.find<SessionController>();

  final RxList<AugmentationHistoryModel> historyItems =
      <AugmentationHistoryModel>[].obs;
  final Rx<AugmentationSummaryModel> summary = AugmentationSummaryModel(
    totalStudents: 0,
    successfulAugmentations: 0,
    needsReview: 0,
  ).obs;

  final RxString selectedClass = 'Semua'.obs;
  final RxBool isLoading = false.obs;
  final RxInt page = 1.obs;
  final RxBool hasMoreData = true.obs;
  final RxString errorMessage = ''.obs;
  static const int _pageSize = 20;

  AugmentationHistoryController(this._repository);

  @override
  void onInit() {
    super.onInit();
    fetchInitialData();
  }

  void fetchInitialData() async {
    isLoading.value = true;
    errorMessage.value = '';
    page.value = 1;
    hasMoreData.value = true;

    try {
      final currentUser = _sessionController.currentUser.value;
      if (currentUser == null) {
        errorMessage.value = 'User not logged in';
        isLoading.value = false;
        return;
      }

      // Fetch summary data
      await _fetchSummary();

      // Fetch history items
      await _fetchHistoryItems();
    } catch (e) {
      errorMessage.value = 'Failed to load data: ${e.toString()}';
      Get.snackbar(
        'Error',
        errorMessage.value,
        snackPosition: SnackPosition.BOTTOM,
      );
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> _fetchSummary() async {
    try {
      final currentUser = _sessionController.currentUser.value;
      if (currentUser == null) return;

      String? classId;
      // If filtering by specific class, convert class name to classId
      // For now, we'll pass null to get all classes summary
      if (selectedClass.value != 'Semua') {
        // TODO: Map class name to classId if needed
        classId = null;
      }

      final result = await _repository.getAugmentationSummary(classId: classId);

      result.fold(
        (failure) {
          errorMessage.value = failure.message;
        },
        (summaryData) {
          // Map API response to AugmentationSummaryModel
          // API returns: total_sessions, completed_sessions, pending_sessions, failed_sessions, total_users, etc.
          // Model needs: totalStudents, successfulAugmentations, needsReview
          summary.value = AugmentationSummaryModel(
            totalStudents: summaryData['total_users'] ??
                summaryData['total_students'] ??
                0,
            successfulAugmentations: summaryData['completed_sessions'] ??
                summaryData['successful_augmentations'] ??
                0,
            needsReview: summaryData['pending_sessions'] ??
                summaryData['needs_review'] ??
                0,
          );
        },
      );
    } catch (e) {
      errorMessage.value = 'Failed to load summary: ${e.toString()}';
    }
  }

  Future<void> _fetchHistoryItems({bool loadMore = false}) async {
    try {
      final currentUser = _sessionController.currentUser.value;
      if (currentUser == null) return;

      if (!loadMore) {
        page.value = 1;
      }

      final offset = (page.value - 1) * _pageSize;

      String? statusFilter;
      // Map selected class filter (if needed for API)
      // For now, we'll get all sessions and filter client-side if needed

      final result = await _repository.getSessionsByUser(
        userId: currentUser.id,
        limit: _pageSize,
        offset: offset,
        status: statusFilter,
      );

      result.fold(
        (failure) {
          errorMessage.value = failure.message;
          hasMoreData.value = false;
        },
        (sessions) {
          if (sessions.isEmpty) {
            hasMoreData.value = false;
            return;
          }

          // Map sessions to history models
          final newItems = sessions
              .where((session) {
                // Filter by class if selected
                if (selectedClass.value != 'Semua') {
                  // Extract class number from className (e.g., "Kelas 10-A" -> "10")
                  final classNum =
                      selectedClass.value.replaceAll('Kelas ', '').trim();
                  return session.className.contains(classNum);
                }
                return true;
              })
              .map((session) => _mapSessionToHistory(session))
              .toList();

          if (loadMore) {
            historyItems.addAll(newItems);
          } else {
            historyItems.value = newItems;
          }

          // Check if there are more pages
          hasMoreData.value = sessions.length == _pageSize;
        },
      );
    } catch (e) {
      errorMessage.value = 'Failed to load history: ${e.toString()}';
      hasMoreData.value = false;
    }
  }

  AugmentationHistoryModel _mapSessionToHistory(
      AugmentationSessionEntity session) {
    // Map status to Indonesian
    String statusText = _mapStatusToIndonesian(session.status);

    // Generate or get avatar URL (placeholder if not available)
    String avatarUrl = _getAvatarUrl(session.studentId, session.studentName);

    return AugmentationHistoryModel(
      studentName: session.studentName,
      studentId: session.studentId,
      avatarUrl: avatarUrl,
      status: statusText,
      originalPhotos: session.originalPhotoCount,
      augmentedPhotos: session.augmentedPhotoCount,
      accuracy: (session.accuracy * 100), // Convert to percentage
      timestamp: session.createdAt,
      duration: session.duration,
      note: session.notes,
      className: session.className,
    );
  }

  String _mapStatusToIndonesian(String status) {
    switch (status.toLowerCase()) {
      case 'completed':
        return 'Berhasil';
      case 'processing':
      case 'pending':
        return 'Sedang Diproses';
      case 'failed':
        return 'Gagal';
      case 'cancelled':
        return 'Dibatalkan';
      default:
        return status;
    }
  }

  String _getAvatarUrl(String studentId, String studentName) {
    // TODO: Get actual avatar URL from student profile API
    // For now, use a placeholder or generate based on studentId
    // This could be fetched from a student profile endpoint
    return 'https://ui-avatars.com/api/?name=${Uri.encodeComponent(studentName)}&background=random&size=128';
  }

  void loadMore() async {
    if (isLoading.value || !hasMoreData.value) return;

    isLoading.value = true;
    try {
      page.value++;
      await _fetchHistoryItems(loadMore: true);
    } catch (e) {
      errorMessage.value = 'Failed to load more data: ${e.toString()}';
      Get.snackbar(
        'Error',
        errorMessage.value,
        snackPosition: SnackPosition.BOTTOM,
      );
    } finally {
      isLoading.value = false;
    }
  }

  void filterByClass(String className) {
    selectedClass.value = className;
    fetchInitialData();
  }

  void applyFilter() {
    // TODO: Implement additional filter logic (date range, status, etc.)
    Get.back(); // Close filter dialog
    fetchInitialData();
  }
}
