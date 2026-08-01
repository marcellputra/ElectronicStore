import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:dio/dio.dart' as dio;

import '../../../../app/data/services/address_service.dart';

class AddressController extends GetxController {
  final AddressService addressService = AddressService();

  // ==========================
  // TEXT CONTROLLER
  // ==========================

  final recipientController = TextEditingController();
  final phoneController = TextEditingController();
  final addressController = TextEditingController();

  // ==========================
  // DATA ALAMAT
  // ==========================
  final addressId = 0.obs;
  final recipient = "".obs;
  final phone = "".obs;
  final address = "".obs;

  // Nanti dipakai saat Google Maps
  final latitude = 0.0.obs;
  final longitude = 0.0.obs;

  // Mengecek apakah alamat sudah ada
  bool get hasAddress => recipient.value.isNotEmpty;

  // ==========================
  // SIMPAN ALAMAT
  // ==========================

  Future<void> saveAddress() async {
    if (recipientController.text.trim().isEmpty ||
        phoneController.text.trim().isEmpty ||
        addressController.text.trim().isEmpty) {
      Get.snackbar(
        "Data belum lengkap",
        "Silakan lengkapi semua data alamat.",
        snackPosition: SnackPosition.BOTTOM,
      );

      return;
    }

    try {
      dio.Response response;

      if (addressId.value == 0) {
        // Tambah alamat baru
        response = await addressService.createAddress(
          recipientName: recipientController.text.trim(),
          phone: phoneController.text.trim(),
          address: addressController.text.trim(),
          latitude: latitude.value,
          longitude: longitude.value,
        );
      } else {
        // Update alamat lama
        response = await addressService.updateAddress(
          id: addressId.value,
          recipientName: recipientController.text.trim(),
          phone: phoneController.text.trim(),
          address: addressController.text.trim(),
          latitude: latitude.value,
          longitude: longitude.value,
        );
      }

      final data = response.data["data"];

      addressId.value = data["id"];

      recipient.value = data["recipient_name"];
      phone.value = data["phone"];
      address.value = data["address"];

      latitude.value = data["latitude"];
      longitude.value = data["longitude"];

      recipientController.text = recipient.value;
      phoneController.text = phone.value;
      addressController.text = address.value;

      Get.back();

      Get.snackbar(
        "Berhasil",
        response.data["message"],
        snackPosition: SnackPosition.BOTTOM,
      );
    } on dio.DioException catch (e) {
      Get.snackbar(
        "Error",
        e.response?.data["message"] ?? "Gagal menyimpan alamat",
        snackPosition: SnackPosition.BOTTOM,
      );
    }
  }

  Future loadAddress() async {
    try {
      final response = await addressService.getAddresses();

      final List data = response.data["data"];

      if (data.isNotEmpty) {
        final addressData = data.first;

        addressId.value = addressData["id"];

        recipient.value = addressData["recipient_name"];
        phone.value = addressData["phone"];
        address.value = addressData["address"];

        latitude.value = (addressData["latitude"] ?? 0).toDouble();
        longitude.value = (addressData["longitude"] ?? 0).toDouble();

        // Tambahkan ini
        recipientController.text = recipient.value;
        phoneController.text = phone.value;
        addressController.text = address.value;
      } else {
        clearAddress();
      }
    } on dio.DioException {}
  }

  Future<void> deleteAddress() async {
    try {
      await addressService.deleteAddress(addressId.value);

      clearAddress();

      Get.back();

      Get.snackbar(
        "Berhasil",
        "Alamat berhasil dihapus",
        snackPosition: SnackPosition.BOTTOM,
      );
    } on dio.DioException catch (e) {
      Get.snackbar(
        "Error",
        e.response?.data["message"] ?? "Gagal menghapus alamat",
        snackPosition: SnackPosition.BOTTOM,
      );
    }
  }

  // ==========================
  // EDIT ALAMAT
  // ==========================

  void loadCurrentAddress() {
    recipientController.text = recipient.value;
    phoneController.text = phone.value;
    addressController.text = address.value;
  }

  // ==========================
  // HAPUS ALAMAT
  // ==========================

  void clearAddress() {
    // Reset ID agar dianggap alamat baru
    addressId.value = 0;

    recipient.value = "";
    phone.value = "";
    address.value = "";

    latitude.value = 0;
    longitude.value = 0;

    recipientController.clear();
    phoneController.clear();
    addressController.clear();
  }

  @override
  void onInit() {
    super.onInit();
    loadAddress();
  }

  @override
  void onClose() {
    recipientController.dispose();
    phoneController.dispose();
    addressController.dispose();
    super.onClose();
  }
}
