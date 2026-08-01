import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../core/services/auth_service.dart';
import '../../../core/services/storage_service.dart';

class ChangePasswordController extends GetxController {
  final AuthService authService = AuthService();

  final oldPasswordController = TextEditingController();
  final newPasswordController = TextEditingController();
  final confirmPasswordController = TextEditingController();

  final isLoading = false.obs;

  // Show / Hide Password
  final isOldPasswordHidden = true.obs;
  final isNewPasswordHidden = true.obs;
  final isConfirmPasswordHidden = true.obs;

  void toggleOldPassword() {
    isOldPasswordHidden.value = !isOldPasswordHidden.value;
  }

  void toggleNewPassword() {
    isNewPasswordHidden.value = !isNewPasswordHidden.value;
  }

  void toggleConfirmPassword() {
    isConfirmPasswordHidden.value = !isConfirmPasswordHidden.value;
  }

  Future<void> changePassword() async {
    // ==========================
    // VALIDASI
    // ==========================

    if (oldPasswordController.text.trim().isEmpty ||
        newPasswordController.text.trim().isEmpty ||
        confirmPasswordController.text.trim().isEmpty) {
      Get.snackbar(
        "Gagal",
        "Semua field wajib diisi.",
        snackPosition: SnackPosition.BOTTOM,
      );
      return;
    }

    if (newPasswordController.text.length < 8) {
      Get.snackbar(
        "Gagal",
        "Password baru minimal 8 karakter.",
        snackPosition: SnackPosition.BOTTOM,
      );
      return;
    }

    if (newPasswordController.text != confirmPasswordController.text) {
      Get.snackbar(
        "Gagal",
        "Konfirmasi password tidak sama.",
        snackPosition: SnackPosition.BOTTOM,
      );
      return;
    }

    if (oldPasswordController.text == newPasswordController.text) {
      Get.snackbar(
        "Gagal",
        "Password baru harus berbeda dari password lama.",
        snackPosition: SnackPosition.BOTTOM,
      );
      return;
    }

    // ==========================
    // REQUEST API
    // ==========================

    try {
      isLoading.value = true;

      await authService.changePassword(
        token: StorageService.token!,
        oldPassword: oldPasswordController.text.trim(),
        newPassword: newPasswordController.text.trim(),
      );

      oldPasswordController.clear();
      newPasswordController.clear();
      confirmPasswordController.clear();

      Get.back();

      Get.snackbar(
        "Berhasil",
        "Password berhasil diperbarui.",
        snackPosition: SnackPosition.BOTTOM,
      );
    } on DioException catch (e) {
      Get.snackbar(
        "Gagal",
        e.response?.data["message"] ?? "Terjadi kesalahan.",
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
    } catch (e) {
      Get.snackbar(
        "Error",
        e.toString(),
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.orange,
        colorText: Colors.white,
      );
    } finally {
      isLoading.value = false;
    }
  }

  @override
  void onClose() {
    oldPasswordController.dispose();
    newPasswordController.dispose();
    confirmPasswordController.dispose();
    super.onClose();
  }
}
