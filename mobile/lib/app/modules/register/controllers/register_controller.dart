import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../core/services/auth_service.dart';
// import 'package:dio/dio.dart';
import '../../../routes/app_routes.dart';
import '../../../core/services/google_auth_service.dart';

class RegisterController extends GetxController {
  final AuthService authService = AuthService();
  final GoogleAuthService googleAuth = GoogleAuthService();
  final agreeTerms = false.obs;
  //==============================
  // Text Editing Controller
  //==============================

  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final confirmPasswordController = TextEditingController();

  //==============================
  // Observable
  //==============================

  var isPasswordHidden = true.obs;
  var isConfirmPasswordHidden = true.obs;
  var isLoading = false.obs;

  //==============================
  // Show / Hide Password
  //==============================

  void togglePassword() {
    isPasswordHidden.value = !isPasswordHidden.value;
  }

  void toggleConfirmPassword() {
    isConfirmPasswordHidden.value = !isConfirmPasswordHidden.value;
  }

  void toggleAgree(bool? value) {
    agreeTerms.value = value ?? false;
  }

  //==============================
  // Register
  //==============================

  Future<void> register() async {
    final name = nameController.text.trim();
    final email = emailController.text.trim();
    final password = passwordController.text.trim();
    final confirmPassword = confirmPasswordController.text.trim();

    // Validasi nama
    if (name.isEmpty) {
      Get.snackbar("Peringatan", "Nama tidak boleh kosong");
      return;
    }

    // Validasi email
    if (email.isEmpty) {
      Get.snackbar("Peringatan", "Email tidak boleh kosong");
      return;
    }

    // Validasi password
    if (password.isEmpty) {
      Get.snackbar("Peringatan", "Password tidak boleh kosong");
      return;
    }

    // Validasi konfirmasi password
    if (password != confirmPassword) {
      Get.snackbar("Peringatan", "Konfirmasi password tidak sama");
      return;
    }

    /// VALIDASI TERMS & CONDITIONS
    if (!agreeTerms.value) {
      Get.snackbar(
        "Peringatan",
        "Silakan setujui Terms & Conditions terlebih dahulu.",
      );
      return;
    }

    // ============================
    // Baru panggil API Register
    // ============================

    try {
      isLoading.value = true;

      final response = await authService.register(
        name: name,
        email: email,
        password: password,
      );

      isLoading.value = false;

      Get.snackbar("Berhasil", response.data["message"]);

      Get.offNamed(AppRoutes.login);
    } catch (e) {
      isLoading.value = false;

      Get.snackbar("Gagal", "Registrasi gagal");
    }
  }

  Future<void> registerWithGoogle() async {
    print("Mengirim ke backend...");

    try {
      final account = await googleAuth.signIn();

      if (account == null) return;

      isLoading.value = true;

      final response = await authService.googleLogin(
        name: account.displayName ?? "",
        email: account.email,
        googleId: account.id,
      );

      isLoading.value = false;

      Get.snackbar("Berhasil", response.data["message"]);

      Get.offNamed(AppRoutes.login);
    } catch (e) {
      isLoading.value = false;

      Get.snackbar("Error", e.toString());

      print(e);
    }
  }

  //==============================
  // Dispose
  //==============================

  @override
  void onClose() {
    nameController.dispose();
    emailController.dispose();
    passwordController.dispose();
    confirmPasswordController.dispose();

    super.onClose();
  }
}
