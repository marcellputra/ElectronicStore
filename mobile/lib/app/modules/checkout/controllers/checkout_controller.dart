import 'package:dio/dio.dart';
import 'package:get/get.dart';

import '../../../data/models/product_model.dart';
import '../../../data/services/checkout_service.dart';
import '../../address/controllers/address_controller.dart';
import '../../cart/controllers/cart_controller.dart';
import '../../main/controllers/main_controller.dart';
import '../../order/controllers/order_controller.dart';
import '../../../routes/app_routes.dart';

class CheckoutController extends GetxController {
  final CartController cartController = Get.find<CartController>();
  final OrderController orderController = Get.find<OrderController>();
  final CheckoutService _checkoutService = CheckoutService();

  final checkoutItems = <Map<String, dynamic>>[].obs;

  final isBuyNow = false.obs;
  final isLoading = false.obs;

  final AddressController addressController = Get.find();

  @override
  void onInit() {
    super.onInit();

    addressController.loadAddress();

    final arguments = Get.arguments;

    if (arguments != null) {
      isBuyNow.value = true;

      final ProductModel product = arguments["product"];

      checkoutItems.add({
        "id": product.id,
        "image": product.image,
        "name": product.name,
        "price": product.price,
        "rating": product.rating,
        "quantity": arguments["quantity"] ?? 1,
      });
    } else {
      checkoutItems.assignAll(
        cartController.cartItems.where((item) => item["selected"] == true),
      );
    }
  }

  // ===========================
  // Alamat
  // ===========================
  final selectedPayment = "COD".obs;

  void selectPayment(String payment) {
    selectedPayment.value = payment;
  }

  // ===========================
  // Format Rupiah
  // ===========================
  String formatRupiah(double value) {
    final number = value.toStringAsFixed(0);

    final buffer = StringBuffer();

    for (int i = 0; i < number.length; i++) {
      if (i > 0 && (number.length - i) % 3 == 0) {
        buffer.write(".");
      }

      buffer.write(number[i]);
    }

    return "Rp $buffer";
  }

  // ===========================
  // Parse Harga
  // ===========================
  double parsePrice(dynamic value) {
    if (value is num) {
      return value.toDouble();
    }

    if (value is String) {
      return double.tryParse(
            value
                .replaceAll("Rp", "")
                .replaceAll(".", "")
                .replaceAll(",", "")
                .trim(),
          ) ??
          0;
    }

    return 0;
  }

  // ===========================
  // Total Item
  // ===========================
  int get totalItems {
    int total = 0;

    for (final item in checkoutItems) {
      total += item["quantity"] as int;
    }

    return total;
  }

  // ===========================
  // Total Harga
  // ===========================
  double get totalPrice {
    double total = 0;

    for (final item in checkoutItems) {
      final double price = parsePrice(item["price"]);
      final int quantity = item["quantity"] ?? 1;

      total += price * quantity;
    }

    return total;
  }

  // ===========================
  // Biaya Pengiriman & Pajak
  // ===========================
  double get shippingCost => 15000;

  double get tax => totalPrice * 0.11;

  double get grandTotal => totalPrice + shippingCost + tax;

  // ===========================
  // Buat Pesanan
  // ===========================
  Future<void> createOrder() async {
    final addressId = addressController.addressId.value;

    if (addressId == 0) {
      Get.snackbar(
        "Alamat belum diisi",
        "Silakan tambahkan alamat pengiriman terlebih dahulu",
        snackPosition: SnackPosition.BOTTOM,
      );
      return;
    }

    if (checkoutItems.isEmpty) {
      Get.snackbar(
        "Produk kosong",
        "Tidak ada produk untuk diproses",
        snackPosition: SnackPosition.BOTTOM,
      );
      return;
    }

    if (selectedPayment.value.isEmpty) {
      Get.snackbar(
        "Metode Pembayaran",
        "Silakan pilih metode pembayaran",
        snackPosition: SnackPosition.BOTTOM,
      );
      return;
    }

    try {
      isLoading.value = true;
      final response = await _checkoutService.checkout(
        addressId, 
        selectedPayment.value,
        buyNowProductId: isBuyNow.value ? checkoutItems.first["id"] : null,
        buyNowQuantity: isBuyNow.value ? checkoutItems.first["quantity"] : null,
      );

      // Notifikasi
      Get.snackbar(
        "Berhasil",
        response.data["message"],
        snackPosition: SnackPosition.BOTTOM,
      );

      // Refresh Cart
      if (Get.isRegistered<CartController>()) {
        Get.find<CartController>().loadCart();
      }

      // Refresh Order
      if (Get.isRegistered<OrderController>()) {
        Get.find<OrderController>().loadOrders();
      }

      // Pindah ke tab Pesanan
      if (Get.isRegistered<MainController>()) {
        Get.find<MainController>().goToOrder();
      }

      // Kembali ke MainView
      Get.offAllNamed(AppRoutes.main);
      
    } on DioException catch (e) {
      String errorMessage = "Terjadi kesalahan";
      if (e.response != null && e.response!.data is Map) {
        errorMessage = e.response!.data["message"] ?? errorMessage;
      } else if (e.message != null) {
        errorMessage = e.message!;
      }
      Get.snackbar(
        "Gagal",
        errorMessage,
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
}
