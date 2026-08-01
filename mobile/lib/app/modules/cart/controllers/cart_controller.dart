import 'package:flutter/foundation.dart';
import 'package:get/get.dart';

import '../../../core/api/api.dart';
import '../../../data/services/cart_service.dart';

class CartController extends GetxController {
  final CartService _cartService = CartService();

  final RxList<Map<String, dynamic>> cartItems = <Map<String, dynamic>>[].obs;
  final RxBool isLoading = false.obs;

  @override
  void onInit() {
    super.onInit();
    loadCart();
  }

  // ===============================
  // Helper Format URL Gambar
  // ===============================
  static String formatImageUrl(String? rawUrl) {
    if (rawUrl == null || rawUrl.trim().isEmpty) return "";

    String formatted = rawUrl.trim();

    // 1. Jika sudah berupa URL lengkap (misal http://192.168.xxx.xxx:5000/uploads/products/iphone.jpg atau http://.../iphone.jpg)
    if (formatted.startsWith("http://") || formatted.startsWith("https://")) {
      try {
        final Uri uri = Uri.parse(formatted);
        formatted = uri.path;
      } catch (_) {}
    }

    // 2. Pastikan path memiliki prefix /uploads/products/
    if (!formatted.contains("uploads/products/")) {
      final String filename = formatted.split("/").last;
      formatted = "/uploads/products/$filename";
    } else if (!formatted.startsWith("/")) {
      formatted = "/$formatted";
    }

    // 3. Gabungkan dengan Api.baseUrl
    final String base = Api.baseUrl.endsWith("/")
        ? Api.baseUrl.substring(0, Api.baseUrl.length - 1)
        : Api.baseUrl;

    return "$base$formatted";
  }

  // ===============================
  // Load Cart dari GET /cart
  // ===============================
  Future<void> loadCart() async {
    try {
      isLoading.value = true;
      final response = await _cartService.getCart();

      if (response.data != null && response.data["success"] == true) {
        final List<dynamic> list = response.data["data"] ?? [];

        // Simpan status checkbox selected sebelum merefresh list
        final Map<int, bool> selectedMap = {
          for (var item in cartItems)
            if (item["id"] != null) (item["id"] as num).toInt(): (item["selected"] ?? true)
        };

        final List<Map<String, dynamic>> newItems = list.map((item) {
          final map = Map<String, dynamic>.from(item as Map);
          final int? id = (map["id"] as num?)?.toInt();
          // Pertahankan status centang jika item sudah ada sebelumnya.
          // Item baru (belum ada di selectedMap) → default TIDAK dicentang.
          map["selected"] = id != null ? (selectedMap[id] ?? false) : false;

          // Format image URL agar valid dan lengkap dengan host + /uploads/products/
          final String rawImg = (map["image"] ?? map["product_image"] ?? "") as String;
          map["image"] = formatImageUrl(rawImg);

          return map;
        }).toList();

        cartItems.assignAll(newItems);
      }
    } catch (e) {
      debugPrint("Error loadCart: $e");
    } finally {
      isLoading.value = false;
    }
  }

  // ===============================
  // Tambah ke Keranjang (POST /cart)
  // ===============================
  Future<void> addToCart(
    dynamic productId, {
    int quantity = 1,
    dynamic id,
    dynamic image,
    dynamic name,
    dynamic price,
    dynamic rating,
  }) async {
    final int targetProductId = productId is int
        ? productId
        : (id is int ? id : (productId is num ? productId.toInt() : 0));

    if (targetProductId == 0) return;

    try {
      final response = await _cartService.addToCart(
        productId: targetProductId,
        quantity: quantity,
      );

      if (response.data != null && response.data["success"] == true) {
        Get.snackbar(
          "Berhasil",
          response.data["message"] ?? "Produk berhasil ditambahkan ke keranjang.",
          snackPosition: SnackPosition.BOTTOM,
        );
      }

      await loadCart();
    } catch (e) {
      debugPrint("Error addToCart: $e");
      Get.snackbar(
        "Gagal",
        "Gagal menambahkan produk ke keranjang",
        snackPosition: SnackPosition.BOTTOM,
      );
    }
  }

  // ===============================
  // Hapus (DELETE /cart/{id})
  // ===============================
  Future<void> removeFromCart(int index) async {
    if (index < 0 || index >= cartItems.length) return;
    final item = cartItems[index];
    final int cartId = (item["id"] as num).toInt();

    try {
      final response = await _cartService.deleteCart(cartId);

      if (response.data != null && response.data["success"] == true) {
        Get.snackbar(
          "Berhasil",
          response.data["message"] ?? "Produk berhasil dihapus dari keranjang.",
          snackPosition: SnackPosition.BOTTOM,
        );
      }

      await loadCart();
    } catch (e) {
      debugPrint("Error removeFromCart: $e");
      Get.snackbar(
        "Gagal",
        "Gagal menghapus produk dari keranjang",
        snackPosition: SnackPosition.BOTTOM,
      );
    }
  }

  // ===============================
  // Tambah Jumlah (PUT /cart/{id})
  // ===============================
  Future<void> increaseQuantity(int index) async {
    if (index < 0 || index >= cartItems.length) return;
    final item = cartItems[index];
    final int cartId = (item["id"] as num).toInt();
    final int currentQty = (item["quantity"] as num?)?.toInt() ?? 1;
    final int newQty = currentQty + 1;

    try {
      await _cartService.updateCart(cartId, newQty);
      await loadCart();
    } catch (e) {
      debugPrint("Error increaseQuantity: $e");
      Get.snackbar(
        "Gagal",
        "Gagal memperbarui jumlah produk",
        snackPosition: SnackPosition.BOTTOM,
      );
    }
  }

  // ===============================
  // Kurangi Jumlah (PUT /cart/{id})
  // ===============================
  Future<void> decreaseQuantity(int index) async {
    if (index < 0 || index >= cartItems.length) return;
    final item = cartItems[index];
    final int cartId = (item["id"] as num).toInt();
    final int currentQty = (item["quantity"] as num?)?.toInt() ?? 1;

    // Jika sudah di angka 1, tombol - tidak melakukan apa-apa (tidak menghapus)
    if (currentQty <= 1) return;

    final int newQty = currentQty - 1;
    try {
      await _cartService.updateCart(cartId, newQty);
      await loadCart();
    } catch (e) {
      debugPrint("Error decreaseQuantity: $e");
      Get.snackbar(
        "Gagal",
        "Gagal memperbarui jumlah produk",
        snackPosition: SnackPosition.BOTTOM,
      );
    }
  }

  // ===============================
  // Total Item
  // ===============================
  int get totalItems {
    int total = 0;
    for (final item in cartItems) {
      total += (item["quantity"] as num?)?.toInt() ?? 1;
    }
    return total;
  }

  // ===============================
  // Total Harga
  // ===============================
  double get totalPrice {
    double total = 0;
    for (final item in cartItems) {
      if (!(item["selected"] ?? true)) continue;

      if (item["subtotal"] != null) {
        total += (item["subtotal"] as num).toDouble();
      } else {
        final double price = (item["price"] as num?)?.toDouble() ?? 0.0;
        final int quantity = (item["quantity"] as num?)?.toInt() ?? 1;
        total += price * quantity;
      }
    }
    return total;
  }

  // ===============================
  // Pilih Produk
  // ===============================
  void toggleSelected(int index) {
    if (index >= 0 && index < cartItems.length) {
      cartItems[index]["selected"] = !(cartItems[index]["selected"] ?? true);
      cartItems.refresh();
    }
  }
}