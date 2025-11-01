import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import '../../../core/theme/app_colors.dart';
import '../controllers/subject_edit_controller.dart';

class SubjectEditView extends GetView<SubjectEditController> {
  const SubjectEditView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[50],
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0.5,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: AppColors.textPrimary),
          onPressed: () => Get.back(),
        ),
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: const [
            Text(
              'Edit Mata Pelajaran',
              style: TextStyle(
                color: AppColors.textPrimary,
                fontSize: 18,
                fontWeight: FontWeight.w600,
              ),
            ),
            Text(
              'Ubah detail mata pelajaran',
              style: TextStyle(
                color: Colors.grey,
                fontSize: 12,
                fontWeight: FontWeight.normal,
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: controller.saveChanges,
            child: const Text(
              'Simpan',
              style: TextStyle(
                color: AppColors.primary,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: controller.formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Subject Icon Section
              Card(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    children: [
                      Obx(() => Container(
                        width: 80,
                        height: 80,
                        decoration: BoxDecoration(
                          color: AppColors.primary.withOpacity(0.1),
                          shape: BoxShape.circle,
                        ),
                        child: Icon(
                          _getIconData(controller.selectedIcon.value),
                          color: AppColors.primary,
                          size: 32,
                        ),
                      )),
                      const SizedBox(height: 16),
                      const Text(
                        'Pilih Ikon Mata Pelajaran',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                          color: AppColors.textPrimary,
                        ),
                      ),
                      const SizedBox(height: 16),
                      GridView.count(
                        shrinkWrap: true,
                        crossAxisCount: 6,
                        mainAxisSpacing: 8,
                        crossAxisSpacing: 8,
                        children: [
                          _buildIconOption('book'),
                          _buildIconOption('calculator'),
                          _buildIconOption('flask'),
                          _buildIconOption('globe'),
                          _buildIconOption('language'),
                          _buildIconOption('palette'),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 16),

              // Subject Name
              Card(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Nama Mata Pelajaran',
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w500,
                          color: AppColors.textPrimary,
                        ),
                      ),
                      const SizedBox(height: 8),
                      TextFormField(
                        initialValue: controller.subject.value.name,
                        onChanged: (value) => controller.subject.update((val) {
                          val?.name = value;
                        }),
                        decoration: InputDecoration(
                          hintText: 'Masukkan nama mata pelajaran',
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                            borderSide: const BorderSide(color: AppColors.primary),
                          ),
                        ),
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Nama mata pelajaran tidak boleh kosong';
                          }
                          return null;
                        },
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 16),

              // Subject Code
              Card(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Kode Mata Pelajaran',
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w500,
                          color: AppColors.textPrimary,
                        ),
                      ),
                      const SizedBox(height: 8),
                      TextFormField(
                        initialValue: controller.subject.value.code,
                        onChanged: (value) => controller.subject.update((val) {
                          val?.code = value;
                        }),
                        decoration: InputDecoration(
                          hintText: 'Masukkan kode mata pelajaran',
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                            borderSide: const BorderSide(color: AppColors.primary),
                          ),
                        ),
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Kode mata pelajaran tidak boleh kosong';
                          }
                          return null;
                        },
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 16),

              // Description
              Card(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Deskripsi',
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w500,
                          color: AppColors.textPrimary,
                        ),
                      ),
                      const SizedBox(height: 8),
                      TextFormField(
                        initialValue: controller.subject.value.description,
                        onChanged: (value) => controller.subject.update((val) {
                          val?.description = value;
                        }),
                        maxLines: 4,
                        decoration: InputDecoration(
                          hintText: 'Masukkan deskripsi mata pelajaran',
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                            borderSide: const BorderSide(color: AppColors.primary),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 16),

              // Credit Hours
              Card(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Jumlah SKS',
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w500,
                          color: AppColors.textPrimary,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Row(
                        children: [
                          IconButton(
                            onPressed: controller.decreaseCreditHours,
                            icon: const Icon(Icons.remove_circle_outline),
                            color: Colors.grey,
                          ),
                          Obx(() => SizedBox(
                            width: 60,
                            child: Text(
                              controller.subject.value.creditHours.toString(),
                              textAlign: TextAlign.center,
                              style: const TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          )),
                          IconButton(
                            onPressed: controller.increaseCreditHours,
                            icon: const Icon(Icons.add_circle_outline),
                            color: Colors.grey,
                          ),
                          const Text(
                            'SKS',
                            style: TextStyle(
                              color: Colors.grey,
                              fontSize: 14,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 16),

              // Category
              Card(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Kategori',
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w500,
                          color: AppColors.textPrimary,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Obx(() => DropdownButtonFormField<String>(
                        value: controller.subject.value.category,
                        decoration: InputDecoration(
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                            borderSide: const BorderSide(color: AppColors.primary),
                          ),
                        ),
                        items: const [
                          DropdownMenuItem(
                            value: 'wajib',
                            child: Text('Mata Pelajaran Wajib'),
                          ),
                          DropdownMenuItem(
                            value: 'pilihan',
                            child: Text('Mata Pelajaran Pilihan'),
                          ),
                          DropdownMenuItem(
                            value: 'muatan-lokal',
                            child: Text('Muatan Lokal'),
                          ),
                          DropdownMenuItem(
                            value: 'ekstrakurikuler',
                            child: Text('Ekstrakurikuler'),
                          ),
                        ],
                        onChanged: (value) {
                          if (value != null) {
                            controller.setCategory(value);
                          }
                        },
                      )),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 16),

              // Level
              Card(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Tingkat Kelas',
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w500,
                          color: AppColors.textPrimary,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Obx(() => Row(
                        children: [
                          Expanded(
                            child: _buildLevelButton('X'),
                          ),
                          const SizedBox(width: 8),
                          Expanded(
                            child: _buildLevelButton('XI'),
                          ),
                          const SizedBox(width: 8),
                          Expanded(
                            child: _buildLevelButton('XII'),
                          ),
                        ],
                      )),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 16),

              // Status
              Card(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Status',
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w500,
                          color: AppColors.textPrimary,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Obx(() => Row(
                        children: [
                          Radio<bool>(
                            value: true,
                            groupValue: controller.subject.value.isActive,
                            onChanged: (value) {
                              if (value != null) controller.setStatus(value);
                            },
                            activeColor: AppColors.primary,
                          ),
                          const Text('Aktif'),
                          const SizedBox(width: 16),
                          Radio<bool>(
                            value: false,
                            groupValue: controller.subject.value.isActive,
                            onChanged: (value) {
                              if (value != null) controller.setStatus(value);
                            },
                            activeColor: AppColors.primary,
                          ),
                          const Text('Tidak Aktif'),
                        ],
                      )),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 24),

              // Action Buttons
              ElevatedButton(
                onPressed: controller.saveChanges,
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primary,
                  minimumSize: const Size.fromHeight(56),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: const Text(
                  'Simpan Perubahan',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              const SizedBox(height: 12),
              ElevatedButton(
                onPressed: controller.deleteSubject,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.red,
                  minimumSize: const Size.fromHeight(56),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: const Text(
                  'Hapus Mata Pelajaran',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildIconOption(String icon) {
    return Obx(() => GestureDetector(
      onTap: () => controller.setIcon(icon),
      child: Container(
        decoration: BoxDecoration(
          color: controller.selectedIcon.value == icon
              ? AppColors.primary.withOpacity(0.1)
              : Colors.grey[100],
          shape: BoxShape.circle,
        ),
        child: Icon(
          _getIconData(icon),
          color: controller.selectedIcon.value == icon
              ? AppColors.primary
              : Colors.grey,
        ),
      ),
    ));
  }

  Widget _buildLevelButton(String level) {
    return Obx(() => ElevatedButton(
      onPressed: () => controller.toggleLevel(level),
      style: ElevatedButton.styleFrom(
        backgroundColor: controller.selectedLevels.contains(level)
            ? AppColors.primary.withOpacity(0.1)
            : Colors.white,
        foregroundColor: controller.selectedLevels.contains(level)
            ? AppColors.primary
            : Colors.grey,
        elevation: 0,
        side: BorderSide(
          color: controller.selectedLevels.contains(level)
              ? AppColors.primary
              : Colors.grey[300]!,
        ),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
      ),
      child: Text('Kelas $level'),
    ));
  }

  IconData _getIconData(String icon) {
    switch (icon) {
      case 'book':
        return FontAwesomeIcons.book;
      case 'calculator':
        return FontAwesomeIcons.calculator;
      case 'flask':
        return FontAwesomeIcons.flask;
      case 'globe':
        return FontAwesomeIcons.globe;
      case 'language':
        return FontAwesomeIcons.language;
      case 'palette':
        return FontAwesomeIcons.palette;
      default:
        return FontAwesomeIcons.book;
    }
  }
}
