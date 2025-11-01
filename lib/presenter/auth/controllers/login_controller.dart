import 'package:get/get.dart';
import 'package:flutter/material.dart';
import '../../../domain/repositories/auth_repository.dart';
import '../../../routes/app_pages.dart';
import '../../../core/controllers/session_controller.dart';

class LoginController extends GetxController {
  final IAuthRepository _authRepository;
  late final TextEditingController emailController;
  late final TextEditingController passwordController;

  final isPasswordVisible = false.obs;
  final rememberMe = false.obs;
  final isLoading = false.obs;

  LoginController(this._authRepository);

  @override
  void onInit() {
    super.onInit();
    emailController = TextEditingController();
    passwordController = TextEditingController();
  }

  void togglePasswordVisibility() {
    isPasswordVisible.value = !isPasswordVisible.value;
  }

  void toggleRememberMe() {
    rememberMe.value = !rememberMe.value;
  }

  Future<void> login() async {
    if (emailController.text.isEmpty || passwordController.text.isEmpty) {
      Get.snackbar(
        'Error',
        'Please fill in all fields',
        snackPosition: SnackPosition.BOTTOM,
      );
      return;
    }

    isLoading.value = true;

    final result = await _authRepository.signInWithEmailAndPassword(
      email: emailController.text,
      password: passwordController.text,
    );

    isLoading.value = false;

    result.fold(
      (failure) {
        String message = failure.message;

        Get.snackbar(
          'Error',
          message,
          snackPosition: SnackPosition.BOTTOM,
        );
      },
      (user) {
        // Use session controller to handle login
        final sessionController = Get.find<SessionController>();
        sessionController.login(user);
      },
    );
  }

  Future<void> loginWithFaceRecognition() async {
    isLoading.value = true;

    try {
      // TODO: Implement face detection to get faceId
      String faceId = 'dummy_face_id';

      final result = await _authRepository.signInWithFaceRecognition(
        faceId: faceId,
      );

      result.fold(
        (failure) {
          String message = failure.message;

          Get.snackbar(
            'Error',
            message,
            snackPosition: SnackPosition.BOTTOM,
          );
        },
        (user) {},
      );
    } finally {
      isLoading.value = false;
    }
  }

  @override
  void onClose() {
    emailController.dispose();
    passwordController.dispose();
    super.onClose();
  }
}
