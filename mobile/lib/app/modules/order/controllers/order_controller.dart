import 'dart:io';
import 'package:dio/dio.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';

import '../../../data/services/order_service.dart';

class OrderController extends GetxController {
  final OrderService _orderService = OrderService();
  
  final orders = <Map<String, dynamic>>[].obs;
  final isLoading = false.obs;

  // ==========================
  // STATUS FILTER
  // ==========================
  final statuses = [
    "Semua",
    "Belum Bayar",
    "Menunggu Verifikasi",
    "Dikemas",
    "Dikirim",
    "Selesai",
  ];

  final selectedStatus = "Semua".obs;

  void changeStatus(String status) {
    selectedStatus.value = status;
  }

  List<Map<String, dynamic>> get filteredOrders {
    if (selectedStatus.value == "Semua") {
      return orders;
    }

    return orders.where((order) {
      return order["status"] == selectedStatus.value;
    }).toList();
  }

  @override
  void onInit() {
    super.onInit();
    loadOrders();
  }

  // ==========================
  // LOAD ORDERS
  // ==========================
  Future<void> loadOrders() async {
    try {
      isLoading.value = true;
      final response = await _orderService.getOrders();
      final List data = response.data["data"];
      
      orders.assignAll(data.map((e) => Map<String, dynamic>.from(e)).toList());
    } on DioException catch (e) {
      Get.snackbar(
        "Gagal memuat pesanan",
        e.response?.data["message"] ?? e.message ?? "Terjadi kesalahan",
        snackPosition: SnackPosition.BOTTOM,
      );
    } catch (e) {
      Get.snackbar(
        "Error",
        e.toString(),
        snackPosition: SnackPosition.BOTTOM,
      );
    } finally {
      isLoading.value = false;
    }
  }

  void refreshOrders() {
    loadOrders();
  }

  final orderDetail = Rxn<Map<String, dynamic>>();
  final isLoadingDetail = false.obs;

  // ==========================
  // LOAD ORDER DETAIL
  // ==========================
  Future<void> loadOrderDetail(int id) async {
    try {
      isLoadingDetail.value = true;
      final response = await _orderService.getOrderDetail(id);
      orderDetail.value = Map<String, dynamic>.from(response.data["data"]);
    } on DioException catch (e) {
      Get.snackbar(
        "Gagal memuat detail pesanan",
        e.response?.data["message"] ?? e.message ?? "Terjadi kesalahan",
        snackPosition: SnackPosition.BOTTOM,
      );
    } catch (e) {
      Get.snackbar(
        "Error",
        e.toString(),
        snackPosition: SnackPosition.BOTTOM,
      );
    } finally {
      isLoadingDetail.value = false;
    }
  }

  // ==========================
  // IMAGE PICKER (Mungkin dipakai untuk payment di masa depan)
  // ==========================
  final ImagePicker _picker = ImagePicker();
  final proofImage = Rx<File?>(null);

  Future<void> pickPaymentProof(int orderIndex) async {
    final XFile? image = await _picker.pickImage(
      source: ImageSource.gallery,
      imageQuality: 80,
    );

    if (image == null) return;
    proofImage.value = File(image.path);
    // Asumsikan kita punya mekanisme API untuk upload bukti pembayaran nanti
    Get.snackbar(
      "Info",
      "Fitur upload bukti bayar dalam pengembangan",
      snackPosition: SnackPosition.BOTTOM,
    );
  }

  // ==========================
  // UPDATE STATUS (Admin)
  // ==========================
  void updateOrderStatus(int index, String status) {
    // orders[index]["status"] = status;
    // orders.refresh();
  }
}
