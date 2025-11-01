import 'package:get/get.dart';
import '../../../domain/entities/user_entity.dart';
import '../../../domain/repositories/teacher_repository.dart';

class TeacherMainController extends GetxController {
  final ITeacherRepository _teacherRepository = Get.find<ITeacherRepository>();

  // Observable variables
  final Rx<UserEntity?> teacher = Rx<UserEntity?>(null);
  final RxString teacherName = 'Loading...'.obs;
  final RxString greeting = 'Selamat pagi'.obs;
  final RxInt presentDays = 0.obs;
  final RxInt lateDays = 0.obs;
  final RxString currentClass = 'Loading...'.obs;
  final RxString attendanceStatus = 'Belum Absen'.obs;
  final RxBool isLoading = true.obs;
  final RxString errorMessage = ''.obs;

  // Recent activities
  final RxList<Map<String, dynamic>> recentActivities =
      <Map<String, dynamic>>[].obs;

  void navigateToAttendance() {
    Get.toNamed('/attendance');
  }

  void navigateToHistory() {
    Get.toNamed('/history');
  }

  void updateGreeting() {
    final hour = DateTime.now().hour;
    if (hour < 12) {
      greeting.value = 'Selamat pagi';
    } else if (hour < 15) {
      greeting.value = 'Selamat siang';
    } else if (hour < 19) {
      greeting.value = 'Selamat sore';
    } else {
      greeting.value = 'Selamat malam';
    }
  }

  // Load teacher data
  Future<void> loadTeacherData() async {
    try {
      isLoading.value = true;
      errorMessage.value = '';

      // Get current user ID (this should come from auth service)
      final userId = 'current-user-id'; // TODO: Get from auth service

      // Get teacher profile
      final teacherResult = await _teacherRepository.getTeacherByUserId(userId);
      teacherResult.fold(
        (failure) {
          errorMessage.value = failure.message;
          teacherName.value = 'Error loading profile';
        },
        (teacherData) {
          teacher.value = teacherData;
          teacherName.value = teacherData.name;
        },
      );

      // Get today's attendance
      await loadTodayAttendance();

      // Get teacher classes
      await loadTeacherClasses();

      // Get analytics
      await loadTeacherAnalytics();

      // Get recent activities
      await loadRecentActivities();
    } catch (e) {
      errorMessage.value = 'Failed to load teacher data: $e';
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> loadTodayAttendance() async {
    if (teacher.value == null) return;

    final result =
        await _teacherRepository.getTodayAttendance(teacher.value!.id);
    result.fold(
      (failure) {
        attendanceStatus.value = 'Belum Absen';
      },
      (attendance) {
        if (attendance.isPresent) {
          attendanceStatus.value = attendance.isCheckedOut
              ? 'Sudah Absen Keluar'
              : 'Sudah Absen Masuk';
        } else if (attendance.isLate) {
          attendanceStatus.value = 'Terlambat';
        } else if (attendance.isAbsent) {
          attendanceStatus.value = 'Tidak Hadir';
        } else if (attendance.isExcused) {
          attendanceStatus.value = 'Izin';
        }
      },
    );
  }

  Future<void> loadTeacherClasses() async {
    if (teacher.value == null) return;

    final result =
        await _teacherRepository.getTeacherClasses(teacher.value!.id);
    result.fold(
      (failure) {
        currentClass.value = 'Tidak ada kelas';
      },
      (classes) {
        if (classes.isNotEmpty) {
          final firstClass = classes.first;
          currentClass.value =
              '${firstClass.className} - ${firstClass.classCode}';
        } else {
          currentClass.value = 'Tidak ada kelas';
        }
      },
    );
  }

  Future<void> loadTeacherAnalytics() async {
    if (teacher.value == null) return;

    final result = await _teacherRepository.getTeacherAnalytics(
      teacherId: teacher.value!.id,
      period: 'monthly',
    );
    result.fold(
      (failure) {
        presentDays.value = 0;
        lateDays.value = 0;
      },
      (analytics) {
        presentDays.value = analytics.presentDays;
        lateDays.value = analytics.lateDays;
      },
    );
  }

  Future<void> loadRecentActivities() async {
    if (teacher.value == null) return;

    final result = await _teacherRepository.getAttendanceHistory(
      teacherId: teacher.value!.id,
      startDate: DateTime.now().subtract(const Duration(days: 7)),
      limit: 5,
    );
    result.fold(
      (failure) {
        recentActivities.clear();
      },
      (attendances) {
        recentActivities.clear();
        for (final attendance in attendances) {
          final activity = {
            'type': attendance.isPresent
                ? 'present'
                : attendance.isLate
                    ? 'late'
                    : 'absent',
            'status': attendance.isPresent
                ? (attendance.isLate ? 'Terlambat' : 'Tepat Waktu')
                : attendance.isAbsent
                    ? 'Tidak Hadir'
                    : 'Izin',
            'time': _formatDateTime(attendance.checkInTime),
            'icon': attendance.isPresent
                ? 'check'
                : attendance.isLate
                    ? 'clock'
                    : 'user-xmark',
            'color': attendance.isPresent
                ? (attendance.isLate ? 'orange' : 'green')
                : attendance.isAbsent
                    ? 'red'
                    : 'blue',
          };
          recentActivities.add(activity);
        }
      },
    );
  }

  String _formatDateTime(DateTime dateTime) {
    final now = DateTime.now();
    final difference = now.difference(dateTime);

    if (difference.inDays == 0) {
      return 'Hari ini, ${dateTime.hour.toString().padLeft(2, '0')}:${dateTime.minute.toString().padLeft(2, '0')}';
    } else if (difference.inDays == 1) {
      return 'Kemarin, ${dateTime.hour.toString().padLeft(2, '0')}:${dateTime.minute.toString().padLeft(2, '0')}';
    } else {
      return '${difference.inDays} hari lalu, ${dateTime.hour.toString().padLeft(2, '0')}:${dateTime.minute.toString().padLeft(2, '0')}';
    }
  }

  // Check in/out methods
  Future<void> checkIn({
    double? latitude,
    double? longitude,
    String? locationName,
    String? notes,
    String? faceId,
    Map<String, dynamic>? deviceInfo,
  }) async {
    if (teacher.value == null) return;

    try {
      isLoading.value = true;
      final result = await _teacherRepository.checkIn(
        teacherId: teacher.value!.id,
        checkInTime: DateTime.now(),
        latitude: latitude,
        longitude: longitude,
        locationName: locationName,
        notes: notes,
        faceId: faceId,
        deviceInfo: deviceInfo,
      );

      result.fold(
        (failure) {
          Get.snackbar('Error', failure.message);
        },
        (attendance) {
          Get.snackbar('Success', 'Berhasil absen masuk');
          loadTodayAttendance();
        },
      );
    } catch (e) {
      Get.snackbar('Error', 'Failed to check in: $e');
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> checkOut({String? notes}) async {
    if (teacher.value == null) return;

    try {
      // Get today's attendance first
      final todayResult =
          await _teacherRepository.getTodayAttendance(teacher.value!.id);
      todayResult.fold(
        (failure) {
          Get.snackbar('Error', 'No attendance record found for today');
        },
        (attendance) async {
          isLoading.value = true;
          final result = await _teacherRepository.checkOut(
            attendanceId: attendance.id,
            checkOutTime: DateTime.now(),
            notes: notes,
          );

          result.fold(
            (failure) {
              Get.snackbar('Error', failure.message);
            },
            (updatedAttendance) {
              Get.snackbar('Success', 'Berhasil absen keluar');
              loadTodayAttendance();
            },
          );
        },
      );
    } catch (e) {
      Get.snackbar('Error', 'Failed to check out: $e');
    } finally {
      isLoading.value = false;
    }
  }

  @override
  void onInit() {
    super.onInit();
    updateGreeting();
    loadTeacherData();
  }
}
