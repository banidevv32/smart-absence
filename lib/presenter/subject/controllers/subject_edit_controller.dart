import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../models/subject_model.dart';

class SubjectEditController extends GetxController {
  final formKey = GlobalKey<FormState>();
  
  final Rx<SubjectModel> subject = SubjectModel(
    id: '',
    name: '',
    code: '',
    description: '',
    creditHours: 3,
    category: 'wajib',
    levels: ['X'],
    isActive: true,
    icon: 'book',
  ).obs;

  final RxList<String> selectedLevels = <String>['X'].obs;
  final RxString selectedIcon = 'book'.obs;

  void setIcon(String icon) {
    selectedIcon.value = icon;
    subject.update((val) {
      val?.icon = icon;
    });
  }

  void toggleLevel(String level) {
    if (selectedLevels.contains(level)) {
      selectedLevels.remove(level);
    } else {
      selectedLevels.add(level);
    }
    subject.update((val) {
      val?.levels = selectedLevels.toList();
    });
  }

  void decreaseCreditHours() {
    if (subject.value.creditHours > 1) {
      subject.update((val) {
        val?.creditHours--;
      });
    }
  }

  void increaseCreditHours() {
    if (subject.value.creditHours < 6) {
      subject.update((val) {
        val?.creditHours++;
      });
    }
  }

  void setCategory(String category) {
    subject.update((val) {
      val?.category = category;
    });
  }

  void setStatus(bool isActive) {
    subject.update((val) {
      val?.isActive = isActive;
    });
  }

  Future<void> saveChanges() async {
    if (!formKey.currentState!.validate()) return;
    
    try {
      // TODO: Implement API call to save changes
      Get.snackbar(
        'Sukses',
        'Perubahan berhasil disimpan',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.green,
        colorText: Colors.white,
      );
      Get.back();
    } catch (e) {
      Get.snackbar(
        'Error',
        'Gagal menyimpan perubahan',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
    }
  }

  Future<void> deleteSubject() async {
    try {
      final result = await Get.dialog(
        AlertDialog(
          title: const Text('Konfirmasi'),
          content: const Text('Apakah Anda yakin ingin menghapus mata pelajaran ini?'),
          actions: [
            TextButton(
              onPressed: () => Get.back(result: false),
              child: const Text('Batal'),
            ),
            TextButton(
              onPressed: () => Get.back(result: true),
              child: const Text('Hapus'),
            ),
          ],
        ),
      );

      if (result == true) {
        // TODO: Implement API call to delete subject
        Get.snackbar(
          'Sukses',
          'Mata pelajaran berhasil dihapus',
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: Colors.green,
          colorText: Colors.white,
        );
        Get.back();
      }
    } catch (e) {
      Get.snackbar(
        'Error',
        'Gagal menghapus mata pelajaran',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
    }
  }
}
