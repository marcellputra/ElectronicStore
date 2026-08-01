import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../core/services/auth_service.dart';
import '../../../core/services/google_auth_service.dart';
import '../../../core/services/storage_service.dart';
import '../../../routes/app_routes.dart';
import '../../cart/controllers/cart_controller.dart';
import '../../home/controllers/home_controller.dart';
import '../../profile/controllers/profile_controller.dart';

class LoginController extends GetxController {
  final AuthService authService = AuthService();
  final GoogleAuthService googleAuth = GoogleAuthService();

  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  final isPasswordHidden = true.obs;
  final isLoading = false.obs;

  void togglePassword() {
    isPasswordHidden.value = !isPasswordHidden.value;
  }

  // ===========================
  // LOGIN EMAIL
  // ===========================

  Future<void> login() async {
    try {
      isLoading.value = true;

      final response = await authService.login(
        emailController.text.trim(),
        passwordController.text.trim(),
      );

      print(response.data);

      final token = response.data["access_token"];
      final user = response.data["user"];

      StorageService.saveToken(token);
      StorageService.saveUserName(user["name"]);
      StorageService.saveUserEmail(user["email"]);
      print("Email disimpan: ${StorageService.userEmail}");
      StorageService.saveUserPhone(user["phone"] ?? "");
      StorageService.saveUserAddress(user["address"] ?? "");

      if (Get.isRegistered<HomeController>()) {
        Get.find<HomeController>().loadUser();
      }

      if (Get.isRegistered<ProfileController>()) {
        await Get.find<ProfileController>().loadProfile();
      }

      if (Get.isRegistered<CartController>()) {
        Get.find<CartController>().loadCart();
      }

      Get.snackbar(
        "Berhasil",
        response.data["message"],
        snackPosition: SnackPosition.BOTTOM,
      );

      Get.offAllNamed(AppRoutes.main);
    } on DioException catch (e) {
      Get.snackbar(
        "Error",
        e.response?.data["message"] ?? e.message ?? "Terjadi kesalahan",
        snackPosition: SnackPosition.BOTTOM,
      );
    } finally {
      isLoading.value = false;
    }
  }

  // ===========================
  // LOGIN GOOGLE
  // ===========================

  Future<void> loginWithGoogle() async {
    try {
      final account = await googleAuth.signIn();

      if (account == null) return;

      isLoading.value = true;

      final response = await authService.googleLogin(
        name: account.displayName ?? "",
        email: account.email,
        googleId: account.id,
      );

      print(response.data);

      final token = response.data["access_token"];
      final user = response.data["user"];

      StorageService.saveToken(token);
      StorageService.saveUserName(user["name"]);
      StorageService.saveUserEmail(user["email"]);
      print("Email disimpan: ${StorageService.userEmail}");
      StorageService.saveUserPhone(user["phone"] ?? "");
      StorageService.saveUserAddress(user["address"] ?? "");

      if (Get.isRegistered<HomeController>()) {
        Get.find<HomeController>().loadUser();
      }

      if (Get.isRegistered<ProfileController>()) {
        await Get.find<ProfileController>().loadProfile();
      }

      if (Get.isRegistered<CartController>()) {
        Get.find<CartController>().loadCart();
      }

      Get.snackbar(
        "Berhasil",
        response.data["message"],
        snackPosition: SnackPosition.BOTTOM,
      );

      Get.offAllNamed(AppRoutes.main);
    } catch (e) {
      Get.snackbar("Error", e.toString(), snackPosition: SnackPosition.BOTTOM);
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
