import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/cart_controller.dart';
import '../../../routes/app_routes.dart';
import '../../../utils/currency_formatter.dart';

class CartView extends GetView<CartController> {
  const CartView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade100,

      appBar: AppBar(
        title: const Text(
          "Keranjang",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        elevation: 0,
      ),

      body: Obx(() {
        if (controller.isLoading.value && controller.cartItems.isEmpty) {
          return const Center(child: CircularProgressIndicator());
        }

        // =========================================
        // KERANJANG KOSONG
        // =========================================
        if (controller.cartItems.isEmpty) {
          return RefreshIndicator(
            onRefresh: () => controller.loadCart(),
            child: SingleChildScrollView(
              physics: const AlwaysScrollableScrollPhysics(),
              child: SizedBox(
                height: MediaQuery.of(context).size.height * 0.7,
                child: const Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.shopping_cart_outlined,
                        size: 80,
                        color: Colors.grey,
                      ),
                      SizedBox(height: 16),
                      Text(
                        "Keranjang masih kosong",
                        style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                      ),
                      SizedBox(height: 8),
                      Text(
                        "Tambahkan produk ke keranjang",
                        style: TextStyle(color: Colors.grey),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          );
        }

        // =========================================
        // ADA PRODUK
        // =========================================
        return RefreshIndicator(
          onRefresh: () => controller.loadCart(),
          child: ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: controller.cartItems.length,
            itemBuilder: (context, index) {
              final item = controller.cartItems[index];

              final String productName =
                  (item["product_name"] ?? item["name"] ?? "") as String;
              final String rawImageUrl =
                  (item["image"] ?? item["product_image"] ?? "") as String;
              final String imageUrl =
                  CartController.formatImageUrl(rawImageUrl);
              final int quantity = (item["quantity"] as num?)?.toInt() ?? 1;

              final double subtotal = item["subtotal"] != null
                  ? (item["subtotal"] as num).toDouble()
                  : (((item["price"] as num?)?.toDouble() ?? 0.0) * quantity);

              return Container(
                margin: const EdgeInsets.only(bottom: 14),
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Row(
                  children: [
                    Checkbox(
                      value: item["selected"] ?? true,
                      onChanged: (_) {
                        controller.toggleSelected(index);
                      },
                    ),
                    // =================================
                    // GAMBAR
                    // =================================
                    ClipRRect(
                      borderRadius: BorderRadius.circular(12),
                      child: Image.network(
                        imageUrl,
                        width: 90,
                        height: 90,
                        fit: BoxFit.cover,
                        errorBuilder: (context, error, stackTrace) {
                          return Container(
                            width: 90,
                            height: 90,
                            color: Colors.grey.shade200,
                            child: const Icon(
                              Icons.image_not_supported_outlined,
                              color: Colors.grey,
                            ),
                          );
                        },
                      ),
                    ),

                    const SizedBox(width: 14),

                    // =================================
                    // INFORMASI (PRODUCT_NAME, SUBTOTAL, QUANTITY)
                    // =================================
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            productName,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 16,
                            ),
                          ),

                          const SizedBox(height: 6),

                          Text(
                            CurrencyFormatter.format(subtotal),
                            style: const TextStyle(
                              fontWeight: FontWeight.bold,
                              color: Colors.blue,
                              fontSize: 16,
                            ),
                          ),

                          const SizedBox(height: 10),

                          Row(
                            children: [
                              IconButton(
                                onPressed: () {
                                  controller.decreaseQuantity(index);
                                },
                                icon: const Icon(Icons.remove_circle_outline),
                              ),

                              Text(
                                quantity.toString(),
                                style: const TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 16,
                                ),
                              ),

                              IconButton(
                                onPressed: () {
                                  controller.increaseQuantity(index);
                                },
                                icon: const Icon(Icons.add_circle_outline),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),

                    // =================================
                    // HAPUS
                    // =================================
                    IconButton(
                      onPressed: () {
                        controller.removeFromCart(index);
                      },
                      icon: const Icon(Icons.delete_outline, color: Colors.red),
                    ),
                  ],
                ),
              );
            },
          ),
        );
      }),

      // ===========================================
      // BOTTOM CHECKOUT
      // ===========================================
      bottomNavigationBar: Obx(() {
        if (controller.cartItems.isEmpty) {
          return const SizedBox.shrink();
        }

        return Container(
          padding: const EdgeInsets.all(16),

          decoration: const BoxDecoration(
            color: Colors.white,

            boxShadow: [
              BoxShadow(
                color: Colors.black12,
                blurRadius: 10,
                offset: Offset(0, -2),
              ),
            ],
          ),

          child: SafeArea(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                // ==========================
                // TOTAL HARGA
                // ==========================
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      "Total Harga",
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                    ),

                    Text(
                      CurrencyFormatter.format(controller.totalPrice),
                      style: const TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: Colors.blue,
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 14),

                // ==========================
                // CHECKOUT
                // ==========================
                SizedBox(
                  width: double.infinity,
                  height: 52,

                  child: ElevatedButton(
                    onPressed: () {
                      final selectedItems = controller.cartItems.where(
                        (item) => item["selected"] == true,
                      );

                      if (selectedItems.isEmpty) {
                        Get.snackbar(
                          "Pilih Produk",
                          "Silakan pilih minimal satu produk.",
                          snackPosition: SnackPosition.BOTTOM,
                        );
                        return;
                      }

                      Get.toNamed(AppRoutes.checkout);
                    },

                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.blue,
                      foregroundColor: Colors.white,

                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(14),
                      ),
                    ),

                    child: const Text(
                      "Lanjut ke Pembayaran",

                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      }),
    );
  }
}
