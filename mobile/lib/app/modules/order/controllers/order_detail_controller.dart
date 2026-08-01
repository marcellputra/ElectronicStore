import 'dart:io';

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';

import '../../../data/services/payment_service.dart';
import 'order_controller.dart';

class OrderDetailController extends GetxController {
  final OrderController orderController = Get.find<OrderController>();
  final PaymentService _paymentService = PaymentService();
  final ImagePicker _picker = ImagePicker();

  final selectedImage = Rx<File?>(null);
  final isUploading = false.obs;

  // Metode pembayaran asli dari data order (Transfer Bank / E-Wallet)
  final paymentMethod = "Transfer Bank".obs;

  late final int orderId;

  @override
  void onInit() {
    super.onInit();
    orderId = Get.arguments as int;
    loadOrderDetail();
  }

  // ==========================
  // LOAD ORDER DETAIL
  // ==========================
  Future<void> loadOrderDetail() async {
    await orderController.loadOrderDetail(orderId);

    // Ambil payment_method dari field order (disimpan saat checkout)
    final order = orderController.orderDetail.value;
    if (order != null) {
      // Prioritas: dari field payment_method di order (lebih akurat)
      final String? orderPaymentMethod = order["payment_method"]?.toString();
      final payment = order["payment"] as Map<String, dynamic>?;
      final String? paymentRecordMethod = payment?["payment_method"]?.toString();
      
      final method = orderPaymentMethod ?? paymentRecordMethod;
      if (method != null && method.isNotEmpty && method != "COD") {
        paymentMethod.value = method;
      }
    }
  }

  // ==========================
  // PICK IMAGE FROM GALLERY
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
  // UPLOAD PAYMENT
  // POST /payment
  // ==========================
  Future<void> uploadPayment(BuildContext context) async {
    final File? image = selectedImage.value;
    if (image == null) return;

    try {
      isUploading.value = true;

      final response = await _paymentService.uploadPayment(
        orderId: orderId,
        imageFile: image,
        paymentMethod: paymentMethod.value,
      );

      if (response.data != null && response.data["success"] == true) {
        // Tutup dialog konfirmasi
        if (context.mounted) Get.back();

        Get.snackbar(
          "Berhasil",
          "Bukti transfer berhasil diupload.",
          snackPosition: SnackPosition.BOTTOM,
        );

        // Reset gambar yang dipilih
        selectedImage.value = null;

        // Refresh order detail agar status terbaru tampil
        await loadOrderDetail();
        // Refresh daftar pesanan agar status terbaru tampil di halaman utama Order
        await orderController.loadOrders();
      }
    } on DioException catch (e) {
      final msg = e.response?.data?["message"]?.toString() ??
          e.message ??
          "Terjadi kesalahan";
      Get.snackbar(
        "Gagal Upload",
        msg,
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
