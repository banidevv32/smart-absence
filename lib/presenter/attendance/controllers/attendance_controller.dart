import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:geolocator/geolocator.dart';
import 'package:camera/camera.dart';

class AttendanceController extends GetxController {
  late CameraController? cameraController;
  RxBool isInitialized = false.obs;
  RxBool isScanning = false.obs;
  RxBool isFaceDetected = false.obs;
  RxString locationName = 'Mencari lokasi...'.obs;
  RxBool isLocationValid = false.obs;
  RxString currentTime = ''.obs;

  @override
  void onInit() {
    super.onInit();
    initializeCamera();
    getCurrentLocation();
    updateTime();
  }

  @override
  void onClose() {
    cameraController?.dispose();
    super.onClose();
  }

  Future<void> initializeCamera() async {
    final cameras = await availableCameras();
    if (cameras.isEmpty) return;

    final frontCamera = cameras.firstWhere(
      (camera) => camera.lensDirection == CameraLensDirection.front,
      orElse: () => cameras.first,
    );

    cameraController = CameraController(
      frontCamera,
      ResolutionPreset.medium,
      enableAudio: false,
    );

    try {
      await cameraController!.initialize();
      isInitialized.value = true;
    } catch (e) {
      print('Error initializing camera: $e');
    }
  }

  Future<void> getCurrentLocation() async {
    try {
      final permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        await Geolocator.requestPermission();
      }

      final position = await Geolocator.getCurrentPosition();
      // Here you would typically reverse geocode the position
      // For demo purposes, we'll use a hardcoded value
      locationName.value = 'SMA Negeri 1 Jakarta';
      isLocationValid.value = true;
    } catch (e) {
      print('Error getting location: $e');
      locationName.value = 'Lokasi tidak ditemukan';
      isLocationValid.value = false;
    }
  }

  void updateTime() {
    currentTime.value = DateTime.now().toLocal().toString().split(' ')[1].substring(0, 5) + ' WIB';
  }

  Future<void> startFaceDetection() async {
    if (!isInitialized.value || isScanning.value) return;

    isScanning.value = true;
    
    // Simulate face detection process
    await Future.delayed(const Duration(seconds: 3));
    isFaceDetected.value = true;
    
    // Simulate successful attendance
    await Future.delayed(const Duration(seconds: 1));
    Get.dialog(
      _buildSuccessDialog(),
      barrierDismissible: false,
    );
  }

  Widget _buildSuccessDialog() {
    return Dialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 64,
              height: 64,
              decoration: BoxDecoration(
                color: Get.theme.primaryColor.withOpacity(0.1),
                shape: BoxShape.circle,
              ),
              child: Icon(
                Icons.check,
                size: 32,
                color: Get.theme.primaryColor,
              ),
            ),
            const SizedBox(height: 16),
            const Text(
              'Absen Berhasil!',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            const Text(
              'Anda telah berhasil melakukan absensi masuk',
              textAlign: TextAlign.center,
              style: TextStyle(color: Colors.grey),
            ),
            const SizedBox(height: 24),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  Get.back();
                  isScanning.value = false;
                  isFaceDetected.value = false;
                },
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 12),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: const Text('Selesai'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
