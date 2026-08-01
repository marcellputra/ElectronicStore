import 'dart:io';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';

import '../../../core/services/auth_service.dart';
import '../../../core/services/storage_service.dart';
import '../../home/controllers/home_controller.dart';
import 'profile_controller.dart';

class EditProfileController extends GetxController {
  final AuthService authService = AuthService();

  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final phoneController = TextEditingController();

  final isLoading = false.obs;

  // ==========================
  // IMAGE PICKER
  // ==========================

  final ImagePicker picker = ImagePicker();

  final selectedImage = Rx<File?>(null);

  @override
  void onInit() {
    super.onInit();
    loadProfile();
  }

  // ==========================
  // LOAD PROFILE
  // ==========================

  Future<void> loadProfile() async {
    try {
      isLoading.value = true;

      final response = await authService.getProfile(StorageService.token!);

      final user = response.data["user"];

      nameController.text = user["name"] ?? "";
      emailController.text = user["email"] ?? "";
      phoneController.text = user["phone"] ?? "";

      StorageService.saveUserName(user["name"] ?? "");
      StorageService.saveUserEmail(user["email"] ?? "");
      StorageService.saveUserPhone(user["phone"] ?? "");
      StorageService.saveUserPhoto(user["photo"] ?? "");

      _refreshUI(user);
    } catch (e) {
      Get.snackbar("Error", e.toString());
    } finally {
      isLoading.value = false;
    }
  }

  // ==========================
  // SIMPAN PROFILE
  // ==========================

  Future<void> saveProfile() async {
    try {
      isLoading.value = true;

      final response = await authService.updateProfile(
        token: StorageService.token!,
        name: nameController.text.trim(),
        phone: phoneController.text.trim(),
      );

      final user = response.data["user"];

      StorageService.saveUserName(user["name"] ?? "");
      StorageService.saveUserEmail(user["email"] ?? "");
      StorageService.saveUserPhone(user["phone"] ?? "");
      StorageService.saveUserPhoto(user["photo"] ?? "");

      _refreshUI(user);

      Get.back();

      Get.snackbar("Berhasil", "Profil berhasil diperbarui");
    } catch (e) {
      Get.snackbar("Error", e.toString());
    } finally {
      isLoading.value = false;
    }
  }

  // ==========================
  // PILIH FOTO
  // ==========================

  Future<void> pickImage() async {
    final XFile? image = await picker.pickImage(
      source: ImageSource.gallery,
      imageQuality: 80,
    );

    if (image == null) return;

    selectedImage.value = File(image.path);

    await uploadPhoto();
  }

  // ==========================
  // UPLOAD FOTO
  // ==========================

  Future<void> uploadPhoto() async {
    if (selectedImage.value == null) return;

    try {
      isLoading.value = true;

      final response = await authService.uploadPhoto(
        token: StorageService.token!,
        image: selectedImage.value!,
      );

      final user = response.data["user"];

      StorageService.saveUserPhoto(user["photo"] ?? "");

      _refreshUI(user);

      selectedImage.refresh();

      Get.snackbar("Berhasil", "Foto profil berhasil diperbarui");
    } catch (e) {
      Get.snackbar("Error", e.toString());
    } finally {
      isLoading.value = false;
    }
  }

  // ==========================
  // HAPUS FOTO PROFIL
  // ==========================

  Future<void> deletePhoto() async {
    try {
      isLoading.value = true;

      final response = await authService.deletePhoto(
        token: StorageService.token!,
      );

      final user = response.data["user"];

      // Hapus dari Storage
      StorageService.saveUserPhoto("");

      // Hapus preview lokal
      selectedImage.value = null;

      // Refresh seluruh tampilan
      _refreshUI(user);

      Get.snackbar("Berhasil", "Foto profil berhasil dihapus");
    } catch (e) {
      Get.snackbar("Error", e.toString());
    } finally {
      isLoading.value = false;
    }
  }

  // ==========================
  // REFRESH HOME & PROFILE
  // ==========================

  void _refreshUI(Map<String, dynamic> user) {
    StorageService.saveUserName(user["name"] ?? "");
    StorageService.saveUserEmail(user["email"] ?? "");
    StorageService.saveUserPhone(user["phone"] ?? "");
    StorageService.saveUserPhoto(user["photo"] ?? "");

    if (Get.isRegistered<HomeController>()) {
      Get.find<HomeController>().userName.value = user["name"] ?? "";
    }

    if (Get.isRegistered<ProfileController>()) {
      final profile = Get.find<ProfileController>();

      profile.userName.value = user["name"] ?? "";
      profile.userEmail.value = user["email"] ?? "";
      profile.userPhone.value = user["phone"] ?? "";
      profile.userPhoto.value = user["photo"] ?? "";
    }
  }

  @override
  void onClose() {
    nameController.dispose();
    emailController.dispose();
    phoneController.dispose();
    super.onClose();
  }
}
