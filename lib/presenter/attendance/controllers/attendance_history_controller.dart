import 'package:get/get.dart';
import '../models/attendance_history_model.dart';

class AttendanceHistoryController extends GetxController {
  final selectedDate = DateTime.now().obs;
  final selectedFilter = 'all'.obs;
  
  final attendanceStats = {
    'present': 142.obs,
    'absent': 14.obs,
  };

  final attendanceList = <AttendanceHistoryModel>[].obs;

  @override
  void onInit() {
    super.onInit();
    loadDummyData();
  }

  void setFilter(String filter) {
    selectedFilter.value = filter;
  }

  void setDate(DateTime date) {
    selectedDate.value = date;
    // TODO: Load data for selected date
  }

  void loadDummyData() {
    attendanceList.assignAll([
      AttendanceHistoryModel(
        studentName: 'Ahmad Rizki',
        studentClass: 'X-A',
        studentId: '12345',
        time: '07:25 WIB',
        status: AttendanceStatus.present,
        imageUrl: 'https://storage.googleapis.com/uxpilot-auth.appspot.com/avatars/avatar-2.jpg',
        note: 'Tepat Waktu',
      ),
      AttendanceHistoryModel(
        studentName: 'Sari Dewi',
        studentClass: 'X-A',
        studentId: '12346',
        time: '07:45 WIB',
        status: AttendanceStatus.late,
        imageUrl: 'https://storage.googleapis.com/uxpilot-auth.appspot.com/avatars/avatar-1.jpg',
        note: '15 menit',
      ),
      AttendanceHistoryModel(
        studentName: 'Budi Santoso',
        studentClass: 'X-A',
        studentId: '12347',
        time: 'Tidak hadir',
        status: AttendanceStatus.sick,
        imageUrl: 'https://storage.googleapis.com/uxpilot-auth.appspot.com/avatars/avatar-3.jpg',
        note: 'Surat dokter',
      ),
      AttendanceHistoryModel(
        studentName: 'Maya Putri',
        studentClass: 'X-A',
        studentId: '12348',
        time: 'Tidak hadir',
        status: AttendanceStatus.absent,
        imageUrl: 'https://storage.googleapis.com/uxpilot-auth.appspot.com/avatars/avatar-6.jpg',
        note: 'Tanpa keterangan',
      ),
      AttendanceHistoryModel(
        studentName: 'Andi Pratama',
        studentClass: 'X-A',
        studentId: '12349',
        time: '07:30 WIB',
        status: AttendanceStatus.present,
        imageUrl: 'https://storage.googleapis.com/uxpilot-auth.appspot.com/avatars/avatar-4.jpg',
        note: 'Tepat Waktu',
      ),
      AttendanceHistoryModel(
        studentName: 'Lisa Maharani',
        studentClass: 'X-A',
        studentId: '12350',
        time: '07:28 WIB',
        status: AttendanceStatus.present,
        imageUrl: 'https://storage.googleapis.com/uxpilot-auth.appspot.com/avatars/avatar-7.jpg',
        note: 'Tepat Waktu',
      ),
    ]);
  }

  List<AttendanceHistoryModel> get filteredAttendanceList {
    if (selectedFilter.value == 'all') {
      return attendanceList;
    }
    return attendanceList.where((item) {
      switch (selectedFilter.value) {
        case 'hadir':
          return item.status == AttendanceStatus.present;
        case 'sakit':
          return item.status == AttendanceStatus.sick;
        case 'alpha':
          return item.status == AttendanceStatus.absent;
        default:
          return true;
      }
    }).toList();
  }

  void exportReport() {
    // TODO: Implement export functionality
    Get.snackbar(
      'Export',
      'Laporan akan diunduh',
      snackPosition: SnackPosition.BOTTOM,
    );
  }
}
