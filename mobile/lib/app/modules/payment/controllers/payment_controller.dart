import 'dart:io';

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';

import '../../../data/services/payment_service.dart';
import '../../order/controllers/order_controller.dart';

class PaymentController extends GetxController {
  final PaymentService _paymentService = PaymentService();
  final ImagePicker _picker = ImagePicker();

  final selectedImage = Rx<File?>(null);
  final isUploading = false.obs;

  final bankNameController = TextEditingController();
  final accountNameController = TextEditingController();

  int get orderId => Get.arguments as int;

  @override
  void onClose() {
    bankNameController.dispose();
    accountNameController.dispose();
    super.onClose();
  }

  // ==========================
  // PILIH GAMBAR DARI GALLERY
  // ==========================
  Future<void> pickImageFromGallery() async {
    final XFile? image = await _picker.pickImage(
      source: ImageSource.gallery,
      imageQuality: 80,
    );
    if (image != null) {
      selectedImage.value = File(image.path);
    }
  }

  // ==========================
  // AMBIL FOTO DARI KAMERA
  // ==========================
  Future<void> pickImageFromCamera() async {
    final XFile? image = await _picker.pickImage(
      source: ImageSource.camera,
      imageQuality: 80,
    );
    if (image != null) {
      selectedImage.value = File(image.path);
    }
  }

  // ==========================
  // UPLOAD PAYMENT
  // ==========================
  Future<void> uploadPayment() async {
    final String bankName = bankNameController.text.trim();
    final String accountName = accountNameController.text.trim();
    final File? image = selectedImage.value;

    // Validasi
    if (bankName.isEmpty) {
      Get.snackbar(
        "Validasi",
        "Nama bank tidak boleh kosong",
        snackPosition: SnackPosition.BOTTOM,
      );
      return;
    }

    if (accountName.isEmpty) {
      Get.snackbar(
        "Validasi",
        "Nama pemilik rekening tidak boleh kosong",
        snackPosition: SnackPosition.BOTTOM,
      );
      return;
    }

    if (image == null) {
      Get.snackbar(
        "Validasi",
        "Silakan pilih bukti transfer terlebih dahulu",
        snackPosition: SnackPosition.BOTTOM,
      );
      return;
    }

    try {
      isUploading.value = true;

      final response = await _paymentService.uploadPayment(
        orderId: orderId,
        imageFile: image,
        paymentMethod: "Transfer Bank",
      );

      if (response.data != null && response.data["success"] == true) {
        Get.snackbar(
          "Berhasil",
          response.data["message"]?.toString() ?? "Bukti transfer berhasil dikirim.",
          snackPosition: SnackPosition.BOTTOM,
        );

        // Refresh order detail agar status terbaru tampil
        final orderController = Get.find<OrderController>();
        await orderController.loadOrderDetail(orderId);

        // Kembali ke halaman Order Detail
        Get.back();
      }
    } on DioException catch (e) {
      Get.snackbar(
        "Gagal Upload",
        e.response?.data?["message"]?.toString() ?? e.message ?? "Terjadi kesalahan",
        snackPosition: SnackPosition.BOTTOM,
      );
    } catch (e) {
      Get.snackbar(
        "Error",
        e.toString(),
        snackPosition: SnackPosition.BOTTOM,
      );
    } finally {
      isUploading.value = false;
    }
  }
}
