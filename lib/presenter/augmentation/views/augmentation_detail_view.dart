import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/augmentation_detail_controller.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/widgets/augmentation_stats_card.dart';
import '../../../core/widgets/process_detail_item.dart';

class AugmentationDetailView extends GetView<AugmentationDetailController> {
  const AugmentationDetailView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF9FAFB),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 1,
        leading: IconButton(
            icon: const Icon(Icons.arrow_back, color: Colors.grey),
            onPressed: () => Get.back(),
          ),
        title: const Text(
          'Detail Hasil Augmentasi',
              style: TextStyle(
            color: AppColors.textPrimary,
            fontSize: 16,
                fontWeight: FontWeight.w600,
          ),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.download, color: Colors.grey),
            onPressed: controller.downloadAllPhotos,
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Student Info Card
              Container(
                padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
                      color: Colors.grey.withOpacity(0.1),
                      spreadRadius: 1,
                      blurRadius: 2,
                      offset: const Offset(0, 1),
          ),
        ],
      ),
      child: Column(
        children: [
          Row(
            children: [
                        Obx(() => CircleAvatar(
                          radius: 32,
                          backgroundImage: NetworkImage(controller.studentImage.value),
                        )),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                              Obx(() => Text(
                                controller.studentName.value,
                      style: const TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: AppColors.textPrimary,
                      ),
                              )),
                    const SizedBox(height: 4),
                              Obx(() => Text(
                                'NIS: ${controller.studentNIS.value} • ${controller.studentClass.value}',
                      style: const TextStyle(
                                  color: Colors.grey,
                        fontSize: 14,
                                ),
                              )),
                              const SizedBox(height: 8),
                              Obx(() => Container(
                                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                decoration: BoxDecoration(
                  color: AppColors.accentGreen.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                                  controller.status.value,
                  style: const TextStyle(
                                    color: AppColors.accentGreen,
                                    fontSize: 12,
                    fontWeight: FontWeight.w500,
                  ),
                                ),
                              )),
                            ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 24),
                    GridView.count(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      crossAxisCount: 2,
                      mainAxisSpacing: 12,
                      crossAxisSpacing: 12,
                      childAspectRatio: 1.5,
            children: [
                        Obx(() => AugmentationStatsCard(
                          value: controller.originalPhotoCount.value.toString(),
                          label: 'Foto Asli',
                        )),
                        Obx(() => AugmentationStatsCard(
                          value: controller.augmentedPhotoCount.value.toString(),
                          label: 'Hasil Augmentasi',
                        )),
                        Obx(() => AugmentationStatsCard(
                          value: '${controller.accuracy.value}%',
                          label: 'Tingkat Akurasi',
                          isPrimary: true,
                        )),
                        Obx(() => AugmentationStatsCard(
                          value: controller.processDuration.value,
                          label: 'Durasi Proses',
                        )),
                      ],
                    ),
                    const SizedBox(height: 16),
                    const Divider(),
                    const SizedBox(height: 8),
                    Obx(() => Text(
                      'Diproses pada: ${controller.processedDate.value}',
                        style: const TextStyle(
                          color: Colors.grey,
                        fontSize: 12,
                      ),
                    )),
                  ],
                ),
              ),

              const SizedBox(height: 16),

              // Process Details
              Container(
                padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
                      color: Colors.grey.withOpacity(0.1),
                      spreadRadius: 1,
                      blurRadius: 2,
                      offset: const Offset(0, 1),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Detail Proses',
            style: TextStyle(
                        fontSize: 16,
              fontWeight: FontWeight.w600,
              color: AppColors.textPrimary,
            ),
          ),
          const SizedBox(height: 16),
                    Obx(() => ProcessDetailItem(
                      label: 'Metode Augmentasi',
                      value: controller.augmentationMethods.join(', '),
                    )),
                    Obx(() => ProcessDetailItem(
                      label: 'Resolusi',
                      value: controller.resolution.value,
                    )),
                    Obx(() => ProcessDetailItem(
                      label: 'Format Output',
                      value: controller.outputFormat.value,
                    )),
                    Obx(() => ProcessDetailItem(
                      label: 'Kualitas',
                      value: controller.quality.value,
                      valueColor: AppColors.accentGreen,
                    )),
                  ],
                ),
              ),

              const SizedBox(height: 16),

              // Original Photos
              Container(
                padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
                      color: Colors.grey.withOpacity(0.1),
                      spreadRadius: 1,
                      blurRadius: 2,
                      offset: const Offset(0, 1),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
                    Obx(() => Text(
                      'Foto Asli (${controller.originalPhotoCount.value})',
                      style: const TextStyle(
                        fontSize: 16,
              fontWeight: FontWeight.w600,
              color: AppColors.textPrimary,
            ),
                    )),
          const SizedBox(height: 16),
                    Obx(() => GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
                      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 3,
                        crossAxisSpacing: 8,
                        mainAxisSpacing: 8,
                        childAspectRatio: 1,
                      ),
                      itemCount: controller.originalPhotos.length + 1,
                      itemBuilder: (context, index) {
                        if (index < controller.originalPhotos.length) {
                          return ClipRRect(
                            borderRadius: BorderRadius.circular(8),
                            child: Image.network(
                              controller.originalPhotos[index],
                              fit: BoxFit.cover,
                            ),
                          );
                        } else {
              return Container(
                decoration: BoxDecoration(
                              color: Colors.grey[200],
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: const Center(
                              child: Text(
                                '+10 lainnya',
                                style: TextStyle(
                                  color: Colors.grey,
                                  fontSize: 12,
                                ),
                              ),
                            ),
                          );
                        }
                      },
                    )),
                  ],
                ),
              ),

              const SizedBox(height: 16),

              // Augmented Photos
              Container(
                padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
                      color: Colors.grey.withOpacity(0.1),
                      spreadRadius: 1,
                      blurRadius: 2,
                      offset: const Offset(0, 1),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Obx(() => Text(
                          'Hasil Augmentasi (${controller.augmentedPhotoCount.value})',
                          style: const TextStyle(
                            fontSize: 16,
              fontWeight: FontWeight.w600,
              color: AppColors.textPrimary,
            ),
                        )),
                        TextButton(
                          onPressed: controller.viewAllAugmentedPhotos,
                          child: const Text(
                            'Lihat Semua',
                            style: TextStyle(
                              color: AppColors.primary,
                              fontSize: 14,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),
                      ],
          ),
          const SizedBox(height: 16),
                    Obx(() => GridView.builder(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 2,
                        crossAxisSpacing: 8,
                        mainAxisSpacing: 16,
                        childAspectRatio: 1,
                      ),
                      itemCount: controller.augmentedPhotos.length,
                      itemBuilder: (context, index) {
                        final photo = controller.augmentedPhotos[index];
                        return Column(
        children: [
                            Expanded(
                              child: ClipRRect(
                                borderRadius: BorderRadius.circular(8),
                                child: Image.network(
                                  photo['url']!,
                                  fit: BoxFit.cover,
                                ),
                              ),
                            ),
                            const SizedBox(height: 4),
          Text(
                              photo['description']!,
            style: const TextStyle(
                                color: Colors.grey,
                                fontSize: 12,
            ),
          ),
        ],
                        );
                      },
                    )),
                  ],
                ),
              ),

              const SizedBox(height: 24),

              // Action Buttons
              ElevatedButton(
                onPressed: controller.downloadAllPhotos,
            style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primary,
              padding: const EdgeInsets.symmetric(vertical: 16),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
                  minimumSize: const Size(double.infinity, 0),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: const [
                    Icon(Icons.download, size: 20),
                    SizedBox(width: 8),
                    Text(
                      'Download Semua Foto',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
          ),
        ),
        const SizedBox(height: 12),
              OutlinedButton(
                onPressed: controller.shareResults,
                style: OutlinedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  side: BorderSide(color: Colors.grey[200]!),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                  minimumSize: const Size(double.infinity, 0),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: const [
                    Icon(Icons.share, size: 20, color: Colors.grey),
                    SizedBox(width: 8),
                    Text(
                      'Bagikan Hasil',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        color: Colors.grey,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}